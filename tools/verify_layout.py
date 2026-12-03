#!/usr/bin/env python3
"""Verify that out/saki.nes differs from the pristine Japanese ROM only in the
regions the Chinese dialogue hack intends to touch, and that the expansion CHR
starts at block $80.  Run after `make rom`.

usage: python3 tools/verify_layout.py [rom.nes]
"""
from __future__ import annotations

import os
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIG = os.path.join(HERE, "Sakigake!! Otoko Juku - Shippuu Ichi Gou Sei (Japan)(1988)(Bandai).nes")
NEW = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "out", "saki.nes")

HEADER = 16
PRG = 0x20000
CHR = 0x20000

# (name, file offset, size) of intended changes
ALLOWED = [
    ("header CHR size byte", 5, 1),
    ("PRG6 reply/script data $8D1F-$92A7", HEADER + 6 * 0x4000 + 0x0D1F, 0x92A8 - 0x8D1F),
    ("PRG6 FUN_PRG6__92ab $92AB-$92C4", HEADER + 6 * 0x4000 + 0x12AB, 26),
    ("PRG6 glyph->tile $93EE-$93FE", HEADER + 6 * 0x4000 + 0x13EE, 0x11),
    ("PRG6 member-change popup image $AE3D-$AE48", HEADER + 6 * 0x4000 + 0x2E3D, 12),
    ("PRG6 CnScriptInit area $BF6F-$BFFF", HEADER + 6 * 0x4000 + 0x3F6F, 0x91),
    ("PRG7 CnMenuNmi $DE1D-$DE6B", HEADER + 7 * 0x4000 + 0x1E1D, 79),
    ("PRG7 CnPpuUpdateNote $DE72-$DE7B", HEADER + 7 * 0x4000 + 0x1E72, 10),
    ("PRG7 SELECT menu cell tables $DEB5-$DEED", HEADER + 7 * 0x4000 + 0x1EB5, 57),
    ("PRG7 CnShadowBanks01 $DF0D-$DF4C", HEADER + 7 * 0x4000 + 0x1F0D, 64),
    ("PRG7 font bank tables + CnChrSetup $DF5D-$DFFF", HEADER + 7 * 0x4000 + 0x1F5D, 163),
    ("PRG7 VBlankHandler jsr CnMenuNmi $E210-$E212", HEADER + 7 * 0x4000 + 0x2210, 3),
    ("PRG7 UpdatePpuFrame jsr CnPpuUpdateNote $E9F4-$E9F6", HEADER + 7 * 0x4000 + 0x29F4, 3),
    ("PRG7 dialogue split handler $E5A8-$E5B2", HEADER + 7 * 0x4000 + 0x25A8, 0x0B),
    ("PRG7 SetChrBanks hook $E87F-$E88A", HEADER + 7 * 0x4000 + 0x287F, 0x0C),
]


def main() -> None:
    orig = open(ORIG, "rb").read()
    new = open(NEW, "rb").read()
    ok = True
    if len(orig) != HEADER + PRG + CHR:
        print(f"FAIL: unexpected original size {len(orig)}")
        sys.exit(1)
    if len(new) != HEADER + PRG + 2 * CHR:
        print(f"FAIL: expected {HEADER + PRG + 2 * CHR} bytes, got {len(new)}")
        ok = False
    allowed = bytearray(len(orig))
    for name, off, size in ALLOWED:
        for i in range(off, off + size):
            allowed[i] = 1
    bad = [i for i in range(min(len(orig), len(new))) if orig[i] != new[i] and not allowed[i]]
    if bad:
        ok = False
        print(f"FAIL: {len(bad)} unexpected PRG/header differences, first at file {bad[0]:#x}")
    else:
        print("OK: PRG/header differences confined to the intended regions")
    if new[:HEADER] != orig[:HEADER][:5] + bytes([0x20]) + orig[:HEADER][6:]:
        ok = False
        print("FAIL: header (expected only byte 5 = $20)")
    if new[HEADER + PRG:HEADER + PRG + CHR] != orig[HEADER + PRG:]:
        ok = False
        print("FAIL: original 128 KiB CHR must stay byte-identical")
    else:
        print("OK: original CHR byte-identical")
    ext = new[HEADER + PRG + CHR:]
    used = [b for b in range(128) if any(ext[b * 1024:(b + 1) * 1024])]
    print(f"expansion CHR: {len(used)} used blocks ${0x80 + used[0]:02X}-${0x80 + used[-1]:02X}, rest zero-filled" if used else "expansion CHR empty")
    contiguous = used == list(range(len(used)))
    if not contiguous:
        print("WARN: used blocks are not contiguous from $80")
    print("RESULT:", "PASS" if ok else "FAIL")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
