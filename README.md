# Blood (1997) - 3dfx at up to 1024x768

**Makes the 3dfx version of Blood run at 1024x768 or 800x600 instead of 512x384, on a real retro PC.**

This tool works on **your own copy of the game**. It never changes your original file: it creates two new ones, `VOODOO.EXE` and `VOODOO.BAT`, next to it.

[Leer en español](README.es.md)

---

## Legal note

- **No game files are included or distributed here.** You need your own copy of the game.
- This is an unofficial hobby project, not affiliated with the owners of the game. "Blood" belongs to its owners. The MIT license of this repository covers only the files in it; it gives no rights over the game.
- No disc check or protection is changed. The new file asks for whatever the original one asks for.

## What does it do?

The game chooses the resolution by itself when it starts, depending on your card:

| 3dfx card | Resolution | Tested on |
|---|---|---|
| Voodoo 2 SLI (two cards) | 1024x768 | **Real hardware** |
| One Voodoo 2 | 800x600 | Simulation only |
| Banshee, Voodoo 3, 4 and 5 | 1024x768 | Simulation only |
| Voodoo 1, Voodoo Rush | 800x600 | Simulation only |

If the card cannot open that resolution, the game tries the next lower one, down to 640x480. The original always uses 512x384.

- **Video Mode menu:** it lists the resolutions of your 3dfx card, and "Automatic (maximum)". Your choice lasts until you exit the game.
- **Colours:** the original picture was too bright and washed out. It is corrected, and you can [adjust it](#benchmark-data-and-brightness).
- **Changing resolution:** the original ran out of memory when going back to a higher one. That is fixed.
- **Voodoo Rush:** the original refused to start with this card. That check of the card is removed.
- **Texts:** the ALPHA notice at start-up now shows who made the patch. The Monolith copyright line is kept.

## What you need

- A PC with a 3dfx card and MS-DOS, Windows 95, 98 or ME.
- **Your own copy of Blood**, with its file `3DFX.EXE` (the 3dfx version of the game, an alpha; 1,557,975 bytes). Only that exact version works.
- **A `glide2x.ovl` that works with your card.** If `3DFX.EXE` already runs on your PC, you have it.
- About 2 MB of free disk space.

The **normal version of the game (`BLOOD.EXE`) is not supported**.

## Step by step (no technical knowledge needed)

1. **Download the zip** from the [Releases page](../../releases/latest): `neopatch_blood-vX.Y.Z.zip`. Unzip it.
2. **Copy `PATCH3D.EXE` to the game folder**, the one that has `3DFX.EXE`.
3. **Run `PATCH3D.EXE`** (double-click it, or type `PATCH3D` in an MS-DOS window). It checks your file, tells you what it is going to create and asks *"Do you want to continue?"*. Press `Y` and Enter to go on. With any other answer it changes nothing. On a slow PC it can take a while: the dots show that it is working.
4. When it says **"Done: VOODOO.EXE was created"**, press Enter. There are two new files: `VOODOO.EXE`, the patched game, and `VOODOO.BAT`, to start it with [benchmark data or another brightness](#benchmark-data-and-brightness).
5. **Start the game with `VOODOO.EXE`** instead of `3DFX.EXE`. If you use a shortcut or a `.BAT` file, make a copy of it and change the name there.

If `3DFX.EXE` is in another folder, give its path: `PATCH3D C:\GAMES\BLOOD\3DFX.EXE`.

### On a modern PC (64-bit Windows, Linux, macOS)

`PATCH3D.EXE` does not run on 64-bit Windows. Use the Python version, which makes exactly the same file:

1. Install [Python 3](https://www.python.org/downloads/).
2. Put `patch3d.py` and `blood3dfx.txt` in the same folder as `3DFX.EXE`.
3. Open a terminal in that folder and type `python patch3d.py`.
4. Copy the new `VOODOO.EXE` and `VOODOO.BAT` to the game folder of your retro PC.

## Undo

Delete `VOODOO.EXE` and `VOODOO.BAT`. Nothing else was changed.

**Never delete `3DFX.EXE`: it is the original file of the game.**

## Benchmark data and brightness

`PATCH3D.EXE` also creates `VOODOO.BAT`. It starts the same game, with the settings that it has inside. To change them, open it with Notepad (right button, Edit):

- `set BENCH=0`: **benchmark data on the screen.** It is off. Change it to `set BENCH=1` to see the frames per second, the triangles, the resolution and the version. The version is always the one of the release: 1.1.0 is shown as `3DFX VERSION 1.1`. Put `0` again to hide it.
- `set BUILD_GAMMA=1.3`: **brightness.** A lower number is brighter.

Start it with a double click, or type `VOODOO.BAT` with its ending: if you type only `VOODOO`, DOS runs `VOODOO.EXE`, without these settings. If you run `PATCH3D.EXE` again, your `VOODOO.BAT` is kept; to get a new one, delete it first.

`VOODOO.BAT` only uses settings that the game itself reads. You can also type them in an MS-DOS window before you start `VOODOO.EXE`:

| Setting | What it does |
|---|---|
| `SET BUILD_FPS=1` | Shows the frames per second |
| `SET BUILD_TRICOUNT=1` | Shows the triangles and the resolution |
| `SET BUILD_VERSION=1` | Shows the version |
| `SET BUILD_GAMMA=1.3` | Brightness |
| `SET BUILD_640X480=1` | No automatic choice: the game uses the resolution of its INI file |

## Common problems

| What you see | What it means / what to do |
|---|---|
| *"File not found"* | `PATCH3D.EXE` is not in the folder of `3DFX.EXE`. Copy it there, or give the path. |
| *"This is not the supported version of 3DFX.EXE"* | Your file is another version, or it was already changed. Only the version in [Technical details](#technical-details) works. Nothing was changed. |
| *"REPLACES the one that already exists"* | There is already a `VOODOO.EXE`. Press `Y` to replace it, or just Enter to leave everything as it is. |
| *"Not enough free disk space"* | Free about 2 MB on that disk and try again. |
| *"Cannot create a file in that folder"* | The folder is read-only (for example, the CD). Copy the game to the hard disk. |
| *"Cannot replace the old VOODOO.EXE"* | Close the game, or remove the read-only attribute of the file. |
| *"This program cannot run in 64-bit mode"* or similar | You are on 64-bit Windows: use `patch3d.py`. |
| The benchmark data is not shown, or DOS says *"Out of environment space"* | DOS may have no room left for the settings. Start the game with `VOODOO.BAT`, which asks for more room. On the author's PC the data was not shown with a simpler `.BAT`, and it is shown with `VOODOO.BAT`. |
| The game does not start, and `3DFX.EXE` does not either | It is not the patch. Check `glide2x.ovl` and the drivers of the card. See also the next section. |

### If the game closes without starting, just after turning on the PC

On the author's PC, after every boot, the Voodoo 2 page of the Windows display properties has to be opened once. Until then, DOS games that use Glide do not start. It also happens with Carmageddon, another game, so this patch is not the cause. **This is only an observation: the cause is not known**, and it may not happen on your PC.

## Tested on

- **Real hardware:** Voodoo 2 SLI with Glide 2.56, at 1024x768 and about 80 frames per second on average. Also the changes to 640x480 and 800x600 and back to 1024x768, the brightness and the menu. This was done with a test build that only differs from `VOODOO.EXE` in three instructions, which keep the benchmark data always on. After that, `VOODOO.EXE` was run on the same PC and the resolution was changed several times without problems.
- **Simulation only:** all the other cards, **also a single Voodoo 2**, and the cases where a resolution cannot be opened. This means that parts of the game were run with a simulated card, not that the game was played.
- **The patchers:** `patch3d.py` was tested on Linux with the real file of the game. `PATCH3D.EXE` and `VOODOO.BAT`, also with the benchmark data on, were tested on the author's retro PC.

The author's retro PC:

- Windows 98 SE (4.10.2222 A)
- CPU: Intel Pentium 4 3.0E (socket 478)
- RAM: 1 GB DDR 400 Kingston
- 2D/AGP card: NVIDIA GeForce 6600 GT, 128 MB
- 3dfx: two Creative 3D Blaster Voodoo 2 12 MB in SLI
- Sound: Sound Blaster Live! CT4830

If you try another card, please open an issue and tell us how it went: card, Windows version and resolution.

## Check your download

Each release has a `SHA256SUMS` file and a build-provenance attestation:

```
sha256sum -c SHA256SUMS
gh attestation verify neopatch_blood-vX.Y.Z.zip --repo j0rd4nc0d3s/neopatch_blood
```

On Windows PowerShell: `Get-FileHash .\neopatch_blood-vX.Y.Z.zip` and compare it with `SHA256SUMS`.

## Technical details

| | Size | SHA-256 |
|---|---|---|
| Supported `3DFX.EXE` | 1,557,975 bytes | `fea4f6ec2f2c9c98e6abaabfff8aa5258ca8129bf0b252897da757eef400745e` |
| Created `VOODOO.EXE` | 1,557,975 bytes | `65441e05eee54489fe19c71eea6b91f8c94412dda0080bd932b832d0e7d4c952` |

- The original is opened read-only. The new file is written with a temporary name (`3DFXTMP0.TMP`), its SHA-256 is checked, and only then it is renamed to `VOODOO.EXE`. If anything fails, the temporary file is deleted and no new file is left.
- Exit code: 0 = done, 1 = error, 2 = cancelled.
- The whole patch is in [`patch/blood3dfx.txt`](patch/blood3dfx.txt), a text file with three kinds of operation: move a block, add a number to a table, and write new bytes. It also has the text of `VOODOO.BAT`. It has no data from the game. The code it adds is explained in [`src/newcode.s`](src/newcode.s).

### For developers

```
patch/blood3dfx.txt      the patch: the only definition, used by both patchers
src/patch3d.c, sha256.*  PATCH3D.EXE
src/newcode.s            commented source of the code that is added to the game
python/patch3d.py        the Python patcher
tools/gen_header.py      turns the definition into the C table of PATCH3D.EXE
tests/                   the tests, with an invented file instead of the game
scripts/                 compiler download, tests, release and repository settings
```

- **Build:** `scripts/get-watcom.sh` (downloads Open Watcom 1.9 and checks its SHA-256) and then `./build.sh`, on Linux.
- **Test:** `scripts/test-host.sh` (gcc, binutils and Python) and `scripts/test-dos.sh` (Open Watcom and DOSBox).
- **Test with the real game file:** `scripts/verify-local.sh /path/to/3DFX.EXE`. It is never run in CI.
- **Version:** it is the one that the game shows. To change it, change the version text in `patch/blood3dfx.txt`, the output SHA-256 and `CHANGELOG.md`; a test checks that they match.
- **Release:** put the date in the version section of `CHANGELOG.md`, merge to `main` and push a tag such as `v1.1.0`.
- **Pull requests:** see [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md). Never commit game files.

## License

[MIT](LICENSE). It covers only the files in this repository, not the game. Use it at your own risk.
