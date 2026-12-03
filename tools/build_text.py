#!/usr/bin/env python3
"""Build the Chinese dialogue assets from text/dialogue_cn.tsv.

Outputs (default under out/gen/, --emit-src writes into src/gen/):
  PRG6_text_cn.asm     replacement data for PRG6 $8D1F-$92A8 (reply tables, script
                       table, script bodies)
  PRG7_fontbank_cn.asm PRG7 $DF5D: 54 BG0 + 54 BG1 font block numbers (108 bytes)
  chr_cn.bin           128 KiB expansion CHR (blocks $80-$FF)
  text_report.md       per-message slot/block usage

Engine model (verified in Mesen, see docs/):
  * A script byte c < $F7 is a glyph code.  slot = c & $3F, block = c >> 6.
    The PRG6 engine ($93EE, patched) writes tile pair (2*slot, 2*slot+1) of the
    BG0 block for slot < $40 and (2*slot+$40, 2*slot+$41) -> BG1 block otherwise.
  * BG0 block = RAM $0137 (NT tiles $00-$7F), BG1 block = $0138 (NT $80-$FF? no:
    tiles $40-$7F).  BG2/BG3 ($0139/$013A) stay original (portrait etc.).
  * Every block carries the window chrome so any block pair can be mapped:
      $00        blank (0x0E $00)        $01-$02  bars (0x0E $01-$02)
      $03-$0C    window frame pieces (0x0D $03-$0C = NT $43-$4C via BG1)
      $39        blinking arrow (0x0D $39 = NT $79 via BG1)
    Glyph pairs therefore live at slots $07-$1B and $1D-$1F (24 per block).
  * BG0 role: $07-$0D public punctuation (，。！？…「」), $0E-$1F own glyphs (17).
  * BG1 role: own glyphs ($47-$5B,$5D-$5F = 24); when a script prints names
    ($F7/$FD/$FE, text comes from the shared reply tables) its BG1 block also
    carries the 13 name glyphs at fixed codes $47-$53, leaving 11 own slots.
  * Control codes (index = code-$F7 in the dispatch table at $92F7):
      $FB nn  window nn&3 + home      $FA  line 2          $F8  clear line 1 + home
      $F9 nn  wait for A              $FC  wait for A (blinking arrow)
      $F7 ReplyA[ActiveCharIdx]  $FD ReplyB[ActiveCharIdx]  $FE ReplyB[$0085]   $FF end

TSV cn_text tokens: {FB:80} {FA} {F8} {F9:40} {FC} {F7} {FD} {FE} {FF}, ⬚ = blank cell,
any other character = glyph.  Lines must be <= 18 cells.

Usage:
    python3 tools/build_text.py            # trial -> out/gen/
    python3 tools/build_text.py --emit-src # real   -> src/gen/
    python3 tools/build_text.py --only script00,script26
"""
from __future__ import annotations

import argparse
import csv
import os
import re
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(HERE, "tools"))
from bdf2nes import BdfFont  # noqa: E402

TSV_PATH = os.path.join(HERE, "text", "dialogue_cn.tsv")
MENU_TSV_PATH = os.path.join(HERE, "text", "menu_select_cn.tsv")
FUSION_BDF_PATH = os.path.join(HERE, "fonts", "fusion-pixel-8px-monospaced-zh_hans.bdf")
CHR_PATH = os.path.join(HERE, "src", "chr.bin")

PUBLIC = ["，", "。", "！", "？", "…", "「", "」"]          # slots $07-$0D (BG0)
NAME_GLYPHS = list(dict.fromkeys("桃富樫杰伊虎丸伊达月光飞燕雷电"))  # 14 distinct, BG1 NAME_SLOTS
NUM_SCRIPTS = 54
FIRST_BLOCK = 0x80
LINE_WIDTH = 18

# Window chrome of the original 0x0D block that the game draws into dialog windows at fixed
# tile numbers: NT $43-$4C (box frame, every layout), $63/$64 (tail + arrow of window 2),
# $6E/$6F (spare arrow pieces), $79 (blinking arrow).  They live at block tiles $03-$0C,
# $22-$25, $2E-$2F and $39 -> glyph slots $01-$06, $11, $12, $17, $1C are unusable.
CHROME_SLOTS = {0x11, 0x12, 0x17}
CHROME_TILES_0D = [(0x03, 0x0D), (0x22, 0x26), (0x2E, 0x30), (0x39, 0x3A)]
SLOTS = [c for c in list(range(0x07, 0x1C)) + [0x1D, 0x1E, 0x1F] if c not in CHROME_SLOTS]  # 21
PUB_SLOTS = SLOTS[:len(PUBLIC)]                            # $07-$0D
OWN_BG0 = SLOTS[len(PUBLIC):]                              # $0E,$0F,$10,$13-$16,$18-$1B,$1D-$1F (14)
NAME_SLOTS = SLOTS[:len(NAME_GLYPHS)]                      # $07-$10,$13-$15 (BG1 only, 13)
OWN_BG1 = SLOTS[len(NAME_GLYPHS):]                         # $16,$18-$1B,$1D-$1F (8)
OWN_BG1_FULL = SLOTS                                       # when no names are needed (21)

PUB_CODES = {ch: 0x07 + i for i, ch in enumerate(PUBLIC)}
NAME_CODES = {ch: 0x40 + slot for slot, ch in zip(NAME_SLOTS, NAME_GLYPHS)}   # $47-$50,$53-$55

TOKEN = re.compile(r"\{[0-9A-F]{2}(:[0-9A-F]{2})?\}|⬚|.", re.S)
CTRL_NO_PARAM = {"F7", "F8", "FA", "FC", "FD", "FE", "FF"}
CTRL_PARAM = {"F9", "FB"}


def read_rows() -> list[dict]:
    return list(csv.DictReader(open(TSV_PATH, encoding="utf-8"), delimiter="\t"))


def parse_text(text: str, label: str) -> list[tuple[str, str]]:
    """-> list of (kind, value): ('g', char) | ('⬚', '') | (code, param or '')"""
    out: list[tuple[str, str]] = []
    for m in TOKEN.finditer(text):
        tok = m.group(0)
        if tok.startswith("{"):
            code = tok[1:3]
            param = tok[4:6] if ":" in tok else None
            if code in CTRL_PARAM:
                if param is None:
                    raise ValueError(f"{label}: {{{code}}} needs a parameter ({{{code}:nn}})")
            elif code in CTRL_NO_PARAM:
                if param is not None:
                    raise ValueError(f"{label}: {{{code}}} takes no parameter")
            else:
                raise ValueError(f"{label}: unknown control code {tok}")
            out.append((code, param or ""))
        elif tok == "⚚":
            out.append(("⬚", ""))
        elif tok in ("\n", "\r", "\t", " "):
            continue
        else:
            out.append(("g", tok))
    return out


def line_lengths(items: list[tuple[str, str]]) -> list[int]:
    lens, cur = [], 0
    for kind, _ in items:
        if kind in ("FB", "F8", "FA"):
            lens.append(cur)
            cur = 0
        elif kind in ("g", "⬚"):
            cur += 1
    lens.append(cur)
    return lens


class Font:
    def __init__(self) -> None:
        self.bdf = BdfFont()
        self.cache: dict[str, tuple[bytes, bytes]] = {}

    def tiles(self, ch: str) -> tuple[bytes, bytes]:
        if ch not in self.cache:
            self.cache[ch] = self.bdf.glyph_tiles(ch)
        return self.cache[ch]


class Allocator:
    """Deduplicates font blocks (code -> glyph maps) and block pairs."""

    def __init__(self) -> None:
        self.blocks: list[dict[int, str]] = []            # index -> code -> glyph
        self.pairs: list[tuple[int, int]] = []            # pair index -> (bg0 idx, bg1 idx)
        self.pair_id: dict[tuple[int, int], int] = {}

    def block_index(self, gmap: dict[int, str]) -> int:
        for i, b in enumerate(self.blocks):
            if b == gmap:
                return i
        self.blocks.append(gmap)
        return len(self.blocks) - 1

    def pair(self, g0: dict[int, str], g1: dict[int, str] | None) -> int:
        i0 = self.block_index(g0)
        key = (i0, i0 if g1 is None else self.block_index(g1))
        if key not in self.pair_id:
            self.pair_id[key] = len(self.pairs)
            self.pairs.append(key)
        return self.pair_id[key]


def build_script(rid: str, text: str, font: Font, alloc: Allocator) -> tuple[bytes, int, int]:
    """-> (encoded bytes, pair index, own glyph count)"""
    items = parse_text(text, rid)
    lens = line_lengths(items)
    if max(lens) > LINE_WIDTH:
        raise ValueError(f"{rid}: line too long ({max(lens)} > {LINE_WIDTH} cells)")
    uses_names = any(k in ("F7", "FD", "FE") for k, _ in items)
    own: list[str] = []
    for kind, v in items:
        if kind != "g" or v in PUB_CODES or (uses_names and v in NAME_CODES):
            continue
        if v not in own:
            if not font.bdf.has(v):
                raise ValueError(f"{rid}: glyph missing in BDF: {v!r}")
            own.append(v)
    cap1 = len(OWN_BG1) if uses_names else len(OWN_BG1_FULL)
    if len(own) > len(OWN_BG0) + cap1:
        raise ValueError(f"{rid}: {len(own)} own glyphs > budget {len(OWN_BG0) + cap1} (names={uses_names})")

    code_of: dict[str, int] = {}
    g0: dict[int, str] = {PUB_CODES[c]: c for c in PUBLIC}
    for ch, slot in zip(own[:len(OWN_BG0)], OWN_BG0):
        code_of[ch] = slot
        g0[slot] = ch
    g1: dict[int, str] | None = None
    if len(own) > len(OWN_BG0) or uses_names:
        g1 = {NAME_CODES[c]: c for c in NAME_GLYPHS} if uses_names else {}
        base = own[len(OWN_BG0):]
        slots = OWN_BG1 if uses_names else OWN_BG1_FULL
        for ch, slot in zip(base, slots):
            code_of[ch] = 0x40 + slot
            g1[0x40 + slot] = ch
        pair = alloc.pair(g0, g1)
    else:
        pair = alloc.pair(g0, None)

    out = bytearray()
    for kind, v in items:
        if kind == "g":
            if v in PUB_CODES:
                out.append(PUB_CODES[v])
            elif uses_names and v in NAME_CODES:
                out.append(NAME_CODES[v])
            else:
                out.append(code_of[v])
        elif kind == "⬚":
            out.append(0x00)
        elif kind in CTRL_PARAM:
            out += bytes([int(kind, 16), int(v, 16)])
        else:
            out.append(int(kind, 16))
    if not out or out[-1] != 0xFF:
        raise ValueError(f"{rid}: script must end with {{FF}}")
    return bytes(out), pair, len(own)


def build_name(text: str) -> bytes:
    items = parse_text(text, text)
    out = bytearray()
    for kind, v in items:
        if kind == "g":
            if v not in NAME_CODES and v not in PUB_CODES:
                raise ValueError(f"name glyph {v!r} is not in the name table")
            out.append(NAME_CODES.get(v, PUB_CODES.get(v, 0)))
        elif kind != "FF":
            raise ValueError(f"unexpected token in name: {kind}")
    out.append(0xFF)
    return bytes(out)


def build_block(gmap: dict[int, str], font: Font) -> bytes:
    orig = open(CHR_PATH, "rb").read()
    b0e = orig[0x0E * 1024:(0x0E + 1) * 1024]
    b0d = orig[0x0D * 1024:(0x0D + 1) * 1024]
    blk = bytearray(1024)
    for t in range(3):
        blk[t * 16:t * 16 + 16] = b0e[t * 16:t * 16 + 16]      # $00-$02
    for a, b in CHROME_TILES_0D:
        for t in range(a, b):
            blk[t * 16:t * 16 + 16] = b0d[t * 16:t * 16 + 16]  # window chrome (CHROME_TILES_0D)
    for code, ch in gmap.items():
        slot = code & 0x3F
        up, lo = font.tiles(ch)
        blk[(2 * slot) * 16:(2 * slot) * 16 + 16] = up
        blk[(2 * slot + 1) * 16:(2 * slot + 1) * 16 + 16] = lo
    return bytes(blk)


# ---- in-battle SELECT menu (8x8 font, NT B rows 24/26/28 cols 15-23) ----
MENU_CELLS = 9                          # cells rewritten per row (cols 15-23)
MENU_TILE_BASE = 0x04                   # menu glyphs live at PPU tiles $04.. (block tiles $04..)
MENU_ROW_ADDR_LO = (0x0F, 0x4F, 0x8F)   # row start addresses in page $2B (rows 24/26/28, col 15)
# original (kana) tile numbers of the 27 cells; written back when the menu closes
MENU_ORG = bytes([0x55, 0x4E, 0x56, 0x5F, 0x08, 0x0B, 0x2C, 0x00, 0x00,
                  0x52, 0x53, 0x4E, 0x54, 0x52, 0x5F, 0x23, 0x2C, 0x00,
                  0x4B, 0x4C, 0x4D, 0x4E, 0x42, 0x4F, 0x50, 0x4C, 0x51])


def build_menu() -> tuple[bytes, bytes, list[str]]:
    """-> (1 KiB block with the 8x8 glyphs, 27 NT cell bytes, menu texts)."""
    font8 = BdfFont(FUSION_BDF_PATH)
    texts = []
    for r in csv.DictReader(open(MENU_TSV_PATH, encoding="utf-8"), delimiter="\t"):
        if r["cn"].strip():
            texts.append(r["cn"].strip())
    if len(texts) != len(MENU_ROW_ADDR_LO):
        raise ValueError(f"menu needs {len(MENU_ROW_ADDR_LO)} items, got {len(texts)}")
    glyphs: dict[str, int] = {}
    cells = bytearray()
    for text in texts:
        row = []
        for ch in text:
            if ch == " ":
                row.append(0x00)
                continue
            if ch not in glyphs:
                if len(glyphs) >= 0x40 - MENU_TILE_BASE:
                    raise ValueError("menu glyph budget exceeded")
                if not font8.has(ch):
                    raise ValueError(f"menu glyph missing in {os.path.basename(FUSION_BDF_PATH)}: {ch!r}")
                glyphs[ch] = len(glyphs)
            row.append(MENU_TILE_BASE + glyphs[ch])
        if len(row) > MENU_CELLS:
            raise ValueError(f"menu item too long ({len(row)} > {MENU_CELLS}): {text}")
        cells += bytes(row + [0x00] * (MENU_CELLS - len(row)))
    block = bytearray(1024)
    for ch, slot in glyphs.items():
        block[(MENU_TILE_BASE + slot) * 16:(MENU_TILE_BASE + slot) * 16 + 16] = font8.glyph_tile8(ch)
    return bytes(block), bytes(cells), texts


# ---- member-change popup ("かわる / つづける" in the original) ----
# The battle prompt is a 4x3 tile image at NT A $210F (row 8, col 15); the original image
# is kana 09 2F 2C / 00 3B 00 / 15 15 0C 2C in PRG6 $AE3D.  In split-2 bottom-window
# scenes the upper half keeps the kana block, so the CN build maps a copy of block 0x0E
# with the four glyph tiles replaced by 8x8 Chinese to show 换人 / 继续.
POPUP_TILES = {0x09: "换", 0x2F: "人", 0x15: "继", 0x0C: "续"}
POPUP_IMAGE = bytes([0x09, 0x2F, 0x00, 0x00,
                     0x00, 0x00, 0x00, 0x00,
                     0x15, 0x0C, 0x00, 0x00])       # must match PRG6 $AE3D


def build_popup() -> bytes:
    font8 = BdfFont(FUSION_BDF_PATH)
    orig = open(CHR_PATH, "rb").read()
    blk = bytearray(orig[0x0E * 1024:(0x0E + 1) * 1024])
    for t, ch in POPUP_TILES.items():
        if not font8.has(ch):
            raise ValueError(f"popup glyph missing in {os.path.basename(FUSION_BDF_PATH)}: {ch!r}")
        blk[t * 16:t * 16 + 16] = font8.glyph_tile8(ch)
    return bytes(blk)


def bfmt(data: bytes, width: int = 16) -> str:
    return "\n".join("        .byte " + ", ".join(f"${b:02X}" for b in data[i:i + width])
                     for i in range(0, len(data), width))


def wordfmt(plist: list[int]) -> str:
    return "\n".join("        .word " + ", ".join(f"${p:04X}" for p in plist[i:i + 8])
                     for i in range(0, len(plist), 8))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--emit-src", action="store_true")
    ap.add_argument("--only", default="")
    args = ap.parse_args()

    font = Font()
    rows = read_rows()
    only = set(args.only.split(",")) if args.only else None
    scripts = {r["id"]: r for r in rows if r["table"] == "script"}
    replyA = {r["id"]: r for r in rows if r["table"] == "replyA"}
    replyB = {r["id"]: r for r in rows if r["table"] == "replyB"}

    # 1) names (shared tables -> fixed BG1 codes)
    name_b = {rid: build_name(replyB[rid]["cn_text"].strip() or replyB[rid]["jp_text"]) for rid in sorted(replyB)}
    name_a = {rid: build_name(replyA[rid]["cn_text"].strip() or replyA[rid]["jp_text"]) for rid in sorted(replyA)}
    rb_bytes, rb_ptr = bytearray(), {}
    for rid in sorted(name_b):
        rb_ptr[rid] = 0x8D3F + len(rb_bytes)
        rb_bytes += name_b[rid]
    ra_bytes, ra_ptr = bytearray(), {}
    for rid in sorted(name_a):
        ra_ptr[rid] = 0x8D60 + len(ra_bytes)
        ra_bytes += name_a[rid]
    if 0x8D3F + len(rb_bytes) > 0x8D60 or 0x8D60 + len(ra_bytes) > 0x8D91:
        sys.exit("reply table overflow")

    # 2) scripts
    alloc = Allocator()
    enc: dict[str, bytes] = {}
    pair_idx: dict[str, int] = {}
    own_count: dict[str, int] = {}
    errors = []
    for i in range(NUM_SCRIPTS):
        rid = f"script{i:02d}"
        if only and rid not in only:
            continue
        cn = scripts[rid]["cn_text"].strip()
        if not cn:
            errors.append(f"{rid}: no cn_text")
            continue
        try:
            data, pair, nown = build_script(rid, cn, font, alloc)
        except ValueError as exc:
            errors.append(str(exc))
            continue
        enc[rid] = data
        pair_idx[rid] = pair
        own_count[rid] = nown
    if errors:
        print("\n".join("ERROR " + e for e in errors))
        sys.exit(1)
    if len(alloc.blocks) + 2 > 0x80:
        print(f"block budget exceeded: {len(alloc.blocks)} + menu/popup blocks > 128")
        sys.exit(1)
    pairs_in_order = alloc.pairs

    # 3) chr_cn.bin: dialogue blocks in allocation order, then the 8x8 SELECT-menu block,
    #    then the kana copy used for the member-change popup
    block_no = {i: FIRST_BLOCK + i for i in range(len(alloc.blocks))}
    menu_block, menu_cells, menu_texts = build_menu()
    menu_bank = FIRST_BLOCK + len(alloc.blocks)
    popup_block = build_popup()
    popup_bank = menu_bank + 1
    if popup_bank > 0xFF:
        print(f"block budget exceeded with the popup block: ${popup_bank:02X}")
        sys.exit(1)
    chr_cn = bytearray(1024 * 128)
    for i, gmap in enumerate(alloc.blocks):
        chr_cn[i * 1024:(i + 1) * 1024] = build_block(gmap, font)
    chr_cn[(menu_bank - FIRST_BLOCK) * 1024:(menu_bank - FIRST_BLOCK + 1) * 1024] = menu_block
    chr_cn[(popup_bank - FIRST_BLOCK) * 1024:(popup_bank - FIRST_BLOCK + 1) * 1024] = popup_block
    # self-check: every dialogue block must carry the window chrome at the original tile numbers
    b0d = open(CHR_PATH, "rb").read()[0x0D * 1024:(0x0D + 1) * 1024]
    for i, gmap in enumerate(alloc.blocks):
        blk = chr_cn[i * 1024:(i + 1) * 1024]
        for a, b in CHROME_TILES_0D:
            for t in range(a, b):
                if blk[t * 16:t * 16 + 16] != b0d[t * 16:t * 16 + 16]:
                    print(f"block ${FIRST_BLOCK + i:02X}: chrome tile ${t:02X} overwritten by a glyph")
                    sys.exit(1)

    def bank_tables() -> tuple[bytes, bytes]:
        b0 = bytearray([0x87] * NUM_SCRIPTS)
        b1 = bytearray([0x88] * NUM_SCRIPTS)
        for rid, p in pair_idx.items():
            i = int(rid[6:])
            b0[i] = block_no[pairs_in_order[p][0]]
            b1[i] = block_no[pairs_in_order[p][1]]
        return bytes(b0), bytes(b1)

    bg0_table, bg1_table = bank_tables()

    # 4) script table + bodies ($8D91-$92A8)
    bodies_base, bodies_end = 0x8DFF, 0x92A8
    flow = bytearray()
    ptrs = []
    empty: int | None = None
    for i in range(NUM_SCRIPTS):
        rid = f"script{i:02d}"
        if rid in enc:
            ptrs.append(bodies_base + len(flow))
            flow += enc[rid]
        else:
            if empty is None:
                empty = bodies_base + len(flow)
                flow += b"\xFF"
            ptrs.append(empty)
    if bodies_base + len(flow) > bodies_end:
        print(f"script region overflow: {len(flow)} > {bodies_end - bodies_base}")
        sys.exit(1)

    # 5) emit
    outdir = os.path.join(HERE, "src", "gen") if args.emit_src else os.path.join(HERE, "out", "gen")
    os.makedirs(outdir, exist_ok=True)
    asm = ["; GENERATED by tools/build_text.py -- do not edit by hand.",
           "; PRG6 data replacing $8D1F-$92A8: reply tables + script table + script bodies.",
           "; Labelled from PRG6.asm right after DAT_PRG6__8d1a (ends before Phase30_PrepareAnim).",
           "",
           "CnReplyATable:",
           wordfmt([ra_ptr[f"replyA{i}"] for i in range(8)]),
           "CnReplyBTable:",
           wordfmt([rb_ptr[f"replyB{i}"] for i in range(8)]),
           "CnReplyBStrings:",
           bfmt(bytes(rb_bytes))]
    pad = 0x8D60 - (0x8D3F + len(rb_bytes))
    if pad:
        asm.append(f"        .res {pad}, $00")
    asm += ["CnReplyAStrings:", bfmt(bytes(ra_bytes))]
    pad = 0x8D91 - (0x8D60 + len(ra_bytes))
    if pad:
        asm.append(f"        .res {pad}, $00")
    asm += ["CnScriptTable:", wordfmt(ptrs), "        .res 2, $FF   ; original filler bytes ($8DFD-$8DFE)",
            "CnScriptBodies:", bfmt(bytes(flow))]
    pad = bodies_end - (bodies_base + len(flow))
    if pad:
        asm.append(f"        .res {pad}, $FF")
    open(os.path.join(outdir, "PRG6_text_cn.asm"), "w").write("\n".join(asm) + "\n")

    asm7 = ["; GENERATED by tools/build_text.py -- do not edit by hand.",
            "; PRG7 font block tables, included at $DF5D (108 bytes) right before CnChrSetup.",
            "CnFontBankTable:",
            bfmt(bg0_table),
            "CnFontBankTableBG1:",
            bfmt(bg1_table)]
    open(os.path.join(outdir, "PRG7_fontbank_cn.asm"), "w").write("\n".join(asm7) + "\n")

    asm7m = ["; GENERATED by tools/build_text.py -- do not edit by hand.",
             "; In-battle SELECT menu (8x8 font). Data for PRG7 CnMenuNmi: 57 bytes, page $DE.",
             f"CnMenuBank = ${menu_bank:02X}",
             f"CnPopupBank = ${popup_bank:02X}",
             "CnMenuRowLo:",
             "        .byte " + ", ".join(f"${b:02X}" for b in MENU_ROW_ADDR_LO) + "   ; NT B rows 24/26/28, col 15 (page $2B)",
             "CnMenuCn:",
             bfmt(menu_cells, 9),
             "CnMenuOrg:",
             bfmt(MENU_ORG, 9)]
    open(os.path.join(outdir, "PRG7_menu_cn.asm"), "w").write("\n".join(asm7m) + "\n")
    open(os.path.join(outdir, "chr_cn.bin"), "wb").write(bytes(chr_cn))

    rep = ["# 文本构建报告\n",
           f"- 字库块总数：{len(alloc.blocks)} / 128（块号 ${FIRST_BLOCK:02X}-${FIRST_BLOCK + len(alloc.blocks) - 1:02X}）",
           f"- 块对（消息）数：{len(pairs_in_order)}",
           f"- 脚本区用量：{len(flow)} / {bodies_end - bodies_base} 字节；回复表 replyB {len(rb_bytes)}/33，replyA {len(ra_bytes)}/49",
           f"- 每块字形槽：公共 {len(PUBLIC)}，专属 BG0 {len(OWN_BG0)}，专属 BG1 {len(OWN_BG1)}（含人名）/ {len(OWN_BG1_FULL)}（无人名）",
           f"- 战斗 SELECT 菜单：8×8 字库块 ${menu_bank:02X}（Fusion Pixel 8px），" + " / ".join(menu_texts),
           f"- 换人提示（かわる/つづける）字库块 ${popup_bank:02X}（0x0E 假名块副本 + 8×8 换/人/继/续），图像 {POPUP_IMAGE.hex(' ')}",
           "",
           "| id | BG0,BG1 | 专属字 | 人名 | 字节 | 行长 |", "|---|---|---|---|---|---|"]
    for i in range(NUM_SCRIPTS):
        rid = f"script{i:02d}"
        if rid not in enc:
            rep.append(f"| {rid} | - | - | - | 未翻译 | - |")
            continue
        b0, b1 = pairs_in_order[pair_idx[rid]]
        uses = any(k in ("F7", "FD", "FE") for k, _ in parse_text(scripts[rid]["cn_text"].strip(), rid))
        lens = line_lengths(parse_text(scripts[rid]["cn_text"].strip(), rid))
        rep.append(f"| {rid} | ${block_no[b0]:02X},${block_no[b1]:02X} | {own_count[rid]} | {'是' if uses else '-'} | {len(enc[rid])} | {'/'.join(map(str, lens))} |")
    rep += ["", "## 字库块内容", "", "| 块 | 字形（代码→字） |", "|---|---|"]
    for i, gmap in enumerate(alloc.blocks):
        items = " ".join(f"{c:02X}:{ch}" for c, ch in sorted(gmap.items()))
        rep.append(f"| ${block_no[i]:02X} | {items} |")
    open(os.path.join(HERE, "out", "text_report.md"), "w").write("\n".join(rep) + "\n")

    print(f"blocks={len(alloc.blocks)} pairs={len(pairs_in_order)} scripts={len(enc)} body={len(flow)}B")
    for p in sorted(os.listdir(outdir)):
        print("  ", p)


if __name__ == "__main__":
    main()
