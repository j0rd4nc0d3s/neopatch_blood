#!/usr/bin/env python3
"""Checks that the version shown by the game is the one of CHANGELOG.md, and the launcher VOODOO.BAT."""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "python"))
from patch3d import Definition  # noqa: E402

VERSION_TEXT = 0x15C294     # position in the file of the text that follows "3DFX VERSION 1."


def main():
    definition = Definition((ROOT / "patch/blood3dfx.txt").read_text(encoding="ascii"))
    text = next(op[2] for op in definition.ops if op[0] == "write" and op[1] == VERSION_TEXT)
    shown = "1." + text.decode("ascii").split(" ")[0]
    full = shown + ".0" if shown.count(".") == 1 else shown     # the game shows 1.1.0 as 1.1
    newest = re.search(r"^## \[([0-9.]+)\]", (ROOT / "CHANGELOG.md").read_text(encoding="utf-8"), re.M).group(1)
    if full != newest:
        sys.exit("FAIL version: the game shows %s and CHANGELOG.md says %s" % (shown, newest))

    lines = definition.launcher.decode("ascii").split("\r\n")
    if [line for line in lines if line.startswith("set BENCH=")] != ["set BENCH=0"]:
        sys.exit("FAIL VOODOO.BAT: the benchmark data must be off by default")
    if definition.output.name not in lines:
        sys.exit("FAIL VOODOO.BAT: it does not start %s" % definition.output.name)
    print("version %s and VOODOO.BAT: ok" % newest)


if __name__ == "__main__":
    main()
