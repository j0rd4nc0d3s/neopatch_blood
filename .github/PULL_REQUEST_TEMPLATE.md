## What does this change?

<!-- Explain the problem and the fix in plain words. -->

## Checklist

- [ ] No game files in this pull request: no `3DFX.EXE`, `VOODOO.EXE`, `blood_3dfx.exe`, `blood_bench.exe`, `BLOOD.EXE`, `glide2x.ovl`, no `*.RFF`, `*.ART`, `*.MAP`, `*.DEM`, `*.SMK` or `*.INI`, nothing from the `tx3dfx` folder (`*.3df`), no disc images or archives.
- [ ] `patch/blood3dfx.txt` has only operations, offsets and new values. No original bytes of the game, and no list of differences between two executables.
- [ ] No disc check or copy protection is removed or bypassed.
- [ ] `scripts/test-host.sh` and `scripts/test-dos.sh` pass.
- [ ] If the patch changed: `src/newcode.s` and the output SHA-256 are updated, the version that the game shows is the one of `CHANGELOG.md`, and `scripts/verify-local.sh` passes with a real `3DFX.EXE`.
- [ ] `README.md`, `README.es.md` and `CHANGELOG.md` (English and Spanish) are updated.
- [ ] I tested it, and I wrote down exactly what I tested (graphics card, Windows version, or emulator).
- [ ] No personal data (names, e-mail addresses, paths with a user name, serial numbers) in files, logs or screenshots.
