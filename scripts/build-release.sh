#!/usr/bin/env bash
# Builds the zip a user downloads from a GitHub release.
# Usage: scripts/build-release.sh <tag>      e.g. scripts/build-release.sh v1.1.0
#
# It packs build/PATCH3D.EXE (run ./build.sh first), the Python patcher, the patch definition and the
# documentation. Order and timestamps are fixed, so the same commit gives the same zip layout.
set -euo pipefail

tag="${1:?usage: $0 <tag>   e.g. v1.1.0}"
if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "error: '$tag' is not a tag like v1.1.0" >&2
  exit 2
fi
cd "$(dirname "$0")/.."
[[ -f build/PATCH3D.EXE ]] || { echo "error: build/PATCH3D.EXE is missing. Run ./build.sh" >&2; exit 1; }

name="neopatch_blood-${tag}"
stage="dist/stage/${name}"
out="dist/${name}.zip"
rm -rf dist/stage "$out"
mkdir -p "$stage"

cp build/PATCH3D.EXE python/patch3d.py patch/blood3dfx.txt README.md README.es.md LICENSE CHANGELOG.md "$stage/"
# Short instructions that Notepad on Windows 95/98 can show (ASCII, CRLF).
sed 's/$/\r/' > "$stage/README.TXT" <<'TXT'
neopatch_blood - Blood 3dfx at up to 1024x768
=========================================================

EN: 1. Copy PATCH3D.EXE to your Blood folder (where 3DFX.EXE is).
    2. Run PATCH3D.EXE. Press Y to continue. It creates VOODOO.EXE and
       VOODOO.BAT. 3DFX.EXE is not changed.
    3. Start the game with VOODOO.EXE instead of 3DFX.EXE.
    To undo it, delete VOODOO.EXE and VOODOO.BAT. Never delete 3DFX.EXE: it is the original.
    Benchmark data on the screen: change BENCH=0 to BENCH=1 in VOODOO.BAT and
    start the game with VOODOO.BAT.
    On 64-bit Windows use patch3d.py (needs Python; keep blood3dfx.txt next to it).
    Full instructions: README.md

ES: 1. Copia PATCH3D.EXE a la carpeta de Blood (donde esta 3DFX.EXE).
    2. Ejecuta PATCH3D.EXE. Pulsa Y para continuar. Crea VOODOO.EXE y
       VOODOO.BAT. 3DFX.EXE no cambia.
    3. Arranca el juego con VOODOO.EXE en lugar de 3DFX.EXE.
    Para deshacerlo, borra VOODOO.EXE y VOODOO.BAT. Nunca borres 3DFX.EXE: es el original.
    Datos de rendimiento en pantalla: cambia BENCH=0 por BENCH=1 en VOODOO.BAT y
    arranca el juego con VOODOO.BAT.
    En Windows de 64 bits usa patch3d.py (necesita Python; deja blood3dfx.txt a su lado).
    Instrucciones completas: README.es.md

Unofficial project. No game files are included.
Proyecto no oficial. No se incluye ningun fichero del juego.
TXT

epoch="$(git log -1 --format=%ct 2>/dev/null || date +%s)"
find "$stage" -exec touch -h -d "@${epoch}" {} +
(cd dist/stage && find "$name" -type f | LC_ALL=C sort | zip -X -q "../${name}.zip" -@)
rm -rf dist/stage

echo "Built $out"
unzip -l "$out"
