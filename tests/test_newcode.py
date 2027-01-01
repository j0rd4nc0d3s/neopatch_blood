#!/usr/bin/env python3
"""Checks that src/newcode.s, assembled, is the new code of patch/blood3dfx.txt (needs GNU binutils)."""
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "python"))
from patch3d import Definition  # noqa: E402

ZONES = ((".text", 0x114EBC, 324), (".zone2", 0x97FAC, 220))    # section, address, free bytes
TO_FILE = 0x53E00 - 0x20000     # from an address of the game's code to its position in the file
# Where the game jumps to the new code: address of the jump, opcode, label of newcode.s
HOOKS = ((0xA0A11, 0xE9, "set_size"), (0xA0C58, 0xE9, "open_failed"), (0x98864, 0xE9, "map_1024"),
         (0x98AE7, 0xE8, "gamma"), (0x8ED13, 0xE8, "menu_list"), (0x69C4C, 0xE9, "menu_click"))


def assemble():
    """Returns the bytes of each section and the address of each label."""
    with tempfile.TemporaryDirectory() as work:
        def tool(*command):
            return subprocess.run(command, cwd=work, check=True, stdout=subprocess.PIPE).stdout.decode()
        tool("as", "--32", "-o", "n.o", str(ROOT / "src/newcode.s"))
        tool("ld", "-m", "elf_i386", "-e", "0", *("--section-start=%s=%#x" % z[:2] for z in ZONES),
             "-o", "n.elf", "n.o")
        code = {}
        for section, _, _ in ZONES:
            tool("objcopy", "-O", "binary", "-j", section, "n.elf", "n.bin")
            code[section] = (Path(work) / "n.bin").read_bytes()
        labels = {words[2]: int(words[0], 16) for words in map(str.split, tool("nm", "n.elf").splitlines())}
    return code, labels


def main():
    code, labels = assemble()
    new = {}        # position in the file -> new byte
    for op in Definition((ROOT / "patch/blood3dfx.txt").read_text(encoding="ascii")).ops:
        if op[0] == "write":
            new.update((op[1] + i, byte) for i, byte in enumerate(op[2]))

    for section, address, free in ZONES:
        wanted = code[section]
        if len(wanted) > free:
            sys.exit("FAIL newcode.s: %s has %d bytes and only %d fit" % (section, len(wanted), free))
        for i in range(free):
            got = new.get(address + TO_FILE + i)
            if got != (wanted[i] if i < len(wanted) else None):
                sys.exit("FAIL newcode.s: the definition is different at %#x (%s)" % (address + i, section))

    for name in ("fx1", "fx2", "fx3"):      # the loader of the game writes an address in these places
        at = labels[name] - ZONES[0][1]
        if code[".text"][at:at + 4] != bytes(4):
            sys.exit("FAIL newcode.s: %s is not zero" % name)

    for address, opcode, label in HOOKS:
        wanted = bytes([opcode]) + (labels[label] - address - 5).to_bytes(4, "little", signed=True)
        if [new.get(address + TO_FILE + i) for i in range(5)] != list(wanted):
            sys.exit("FAIL newcode.s: the jump at %#x does not go to %s" % (address, label))
    print("newcode.s: ok, %s bytes, %d jumps" % (" + ".join(str(len(c)) for c in code.values()), len(HOOKS)))


if __name__ == "__main__":
    main()
