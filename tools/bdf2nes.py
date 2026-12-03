#!/usr/bin/env python3
"""BDF -> NES 2bpp tile renderer for the 8x12 Chinese dialogue font.

Each glyph becomes a vertical pair of 8x8 tiles (what the dialogue engine
already emits for every character: [upper tile][lower tile], $82 vertical
PPU writes):

    upper tile rows 2-7  <- glyph rows 0-5
    lower tile rows 0-5  <- glyph rows 6-11
    (2 px empty above and below the 8x12 glyph inside the 16 px cell)

Palette index 1 is used for glyph pixels (white, matching the original kana).

Consecutive identical punctuation is merged into one glyph cell:
  "……" -> one ellipsis cell, "——" -> one rule cell (saves slots).

Usage:
    from bdf2nes import BdfFont
    f = BdfFont("fonts/400-native-8x12.bdf")
    tiles = f.glyph_tiles("汉")      # -> (16 bytes, 16 bytes)
    f.preview("中文测试", "out.png")  # PNG contact sheet
"""
from __future__ import annotations

import os
import re

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BDF_PATH = os.path.join(HERE, "fonts", "400-native-8x12.bdf")

MERGE_PAIRS = {("…", "…"), ("—", "—")}

# characters the builder never encodes (drawn by fixed tiles instead)
FIXED_STRIP = set("\n\r\t")


def pack_tile(rows: list[int]) -> bytes:
    """8 one-byte rows (bit 7 = leftmost pixel) -> NES 2bpp tile using palette
    index 1: bitplane 0 = rows, bitplane 1 = 0."""
    assert len(rows) == 8
    return bytes(r & 0xFF for r in rows) + bytes(8)


class BdfFont:
    def __init__(self, path: str = BDF_PATH):
        self.path = path
        self.glyphs: dict[int, list[str]] = {}  # codepoint -> bitmap rows (hex strings)
        self.bbx: dict[int, tuple[int, int, int, int]] = {}  # codepoint -> (w, h, x0, y0)
        self.ascent = 10
        self.descent = 2
        pat = re.compile(
            r"STARTCHAR \S+\nENCODING (\d+)\nSWIDTH \d+ \d+\nDWIDTH \d+ \d+\n"
            r"BBX (\d+) (\d+) (-?\d+) (-?\d+)\nBITMAP\n((?:[0-9A-Fa-f]+\n)*)ENDCHAR"
        )
        text = open(path, encoding="utf-8", errors="replace").read()
        m = re.search(r"^FONT_ASCENT (\d+)", text, re.M)
        if m:
            self.ascent = int(m.group(1))
        m = re.search(r"^FONT_DESCENT (\d+)", text, re.M)
        if m:
            self.descent = int(m.group(1))
        for m in pat.finditer(text):
            enc = int(m.group(1))
            self.glyphs[enc] = m.group(6).strip("\n").split("\n") if m.group(6).strip() else []
            self.bbx[enc] = tuple(int(x) for x in m.group(2, 3, 4, 5))

    def has(self, ch: str) -> bool:
        return ord(ch) in self.glyphs

    def bitmap12(self, ch: str) -> list[int]:
        """12-row em bitmap of the 8x12 dialogue font (ascent 10 + descent 2)."""
        return self.bitmap(ch, 12)

    def bitmap8(self, ch: str) -> list[int]:
        """8-row em bitmap of an 8px font (Fusion Pixel: ascent 7 + descent 1)."""
        return self.bitmap(ch, 8)

    def glyph_tile8(self, ch: str) -> bytes:
        """One 8x8 2bpp tile (palette index 1) for a glyph of an 8px BDF."""
        return pack_tile(self.bitmap8(ch))

    def bitmap(self, ch: str, em_h: int) -> list[int]:
        """Em bitmap of em_h rows (row 0 = top), bit i (0x80>>i) = pixel col i.
        The em box is ascent + descent rows tall; the glyph's BBX is placed by its y offset."""
        rows = self.glyphs.get(ord(ch))
        if rows is None:
            raise KeyError(f"glyph missing in BDF: {ch!r} U+{ord(ch):04X}")
        if ord(ch) not in self.bbx:
            self.bbx[ord(ch)] = self._bbx(ord(ch))
        w, h, x0, y0 = self.bbx[ord(ch)]
        em = [0] * em_h
        top = self.ascent - (y0 + h)
        for r, hexline in enumerate(rows):
            v = int(hexline, 16)
            nbytes = len(hexline) // 2
            fullbytes = (w + 7) // 8
            if nbytes < fullbytes:  # row bytes truncated: left-align to full stride
                v <<= (fullbytes - nbytes) * 8
            nbits = fullbytes * 8
            emrow = top + r
            if not (0 <= emrow < 12):
                continue
            for c in range(w):
                if (v >> (nbits - 1 - c)) & 1:
                    col = x0 + c
                    if 0 <= col < 8:
                        em[emrow] |= 0x80 >> col
        return em

    def _bbx(self, enc: int) -> tuple[int, int, int, int]:
        pat = re.compile(
            r"STARTCHAR \S+\nENCODING " + str(enc) +
            r"\nSWIDTH \d+ \d+\nDWIDTH \d+ \d+\nBBX (\d+) (\d+) (-?\d+) (-?\d+)\nBITMAP"
        )
        m = pat.search(open(self.path, encoding="utf-8", errors="replace").read())
        return tuple(int(x) for x in m.groups())  # type: ignore[return-value]


    def glyph_tiles(self, ch: str) -> tuple[bytes, bytes]:
        """(upper tile bytes, lower tile bytes), 2bpp, palette 1."""
        em = self.bitmap12(ch)
        upper = [0] * 8
        lower = [0] * 8
        for r in range(6):  # glyph rows 0-5 -> upper rows 2-7
            upper[2 + r] = em[r]
        for r in range(6):  # glyph rows 6-11 -> lower rows 0-5
            lower[r] = em[6 + r]

        # NES 2bpp tile = 8 bytes bitplane 0 (rows 0-7) followed by 8 bytes bitplane 1
        return pack_tile(upper), pack_tile(lower)

    # ---- merged punctuation ----
    def merged_tiles(self, a: str, b: str) -> tuple[bytes, bytes]:
        """Two punctuation glyphs side by side squeezed into one cell."""
        ema = self.bitmap12(a)
        emb = self.bitmap12(b)
        em = [0] * 12
        for r in range(12):
            left = 0
            right = 0
            for c in range(4):
                if ema[r] & (0x80 >> c):
                    left |= 0x80 >> c
                if emb[r] & (0x80 >> (4 + c)):
                    left |= 0x08 >> c
            em[r] = left | right
        upper = [0] * 8
        lower = [0] * 8
        for r in range(6):
            upper[2 + r] = em[r]
        for r in range(6):
            lower[r] = em[6 + r]

        return pack_tile(upper), pack_tile(lower)

    # ---- preview ----
    def preview(self, text: str, out_png: str, scale: int = 8) -> None:
        from PIL import Image, ImageDraw
        glyphs: list[tuple[str, list[int]]] = []
        i = 0
        while i < len(text):
            ch = text[i]
            if i + 1 < len(text) and (ch, text[i + 1]) in MERGE_PAIRS:
                em = self._merge_em(ch, text[i + 1])
                glyphs.append((ch + text[i + 1], em))
                i += 2
            else:
                glyphs.append((ch, self.bitmap12(ch)))
                i += 1
        W = 8 * scale
        H = (12 * scale + 4) * len(glyphs) + 4
        img = Image.new("RGB", (W + 8, H), (30, 30, 30))
        d = ImageDraw.Draw(img)
        for gi, (_, em) in enumerate(glyphs):
            y0 = 4 + gi * (12 * scale + 4)
            for r in range(12):
                for c in range(8):
                    if em[r] & (0x80 >> c):
                        d.rectangle([4 + c * scale, y0 + r * scale,
                                     4 + (c + 1) * scale - 1, y0 + (r + 1) * scale - 1],
                                    fill=(255, 255, 255))
        img.save(out_png)

    def _merge_em(self, a: str, b: str) -> list[int]:
        ema, emb = self.bitmap12(a), self.bitmap12(b)
        em = [0] * 12
        for r in range(12):
            v = 0
            for c in range(4):
                if ema[r] & (0x80 >> c):
                    v |= 0x80 >> c
                if emb[r] & (0x80 >> (4 + c)):
                    v |= 0x08 >> c
            em[r] = v
        return em


def text_glyphs(font: BdfFont, text: str) -> list[tuple[str, bytes, bytes]]:
    """Encode a string into glyph list; merges punctuation pairs; validates."""
    out: list[tuple[str, bytes, bytes]] = []
    i = 0
    while i < len(text):
        ch = text[i]
        if ch in FIXED_STRIP:
            i += 1
            continue
        if i + 1 < len(text) and (ch, text[i + 1]) in MERGE_PAIRS:
            out.append((ch + text[i + 1], *font.merged_tiles(ch, text[i + 1])))
            i += 2
            continue
        if not font.has(ch):
            raise KeyError(f"glyph missing: {ch!r} U+{ord(ch):04X}")
        out.append((ch, *font.glyph_tiles(ch)))
        i += 1
    return out


if __name__ == "__main__":
    import sys
    font = BdfFont()
    text = sys.argv[1] if len(sys.argv) > 1 else "汉字测试：男塾塾长江田岛平八，一号生。桃富樫虎丸！？…——"
    out = sys.argv[2] if len(sys.argv) > 2 else "out/glyph_preview.png"
    font.preview(text, out)
    print(f"preview: {out}  glyphs: {len(text_glyphs(font, text))}")
