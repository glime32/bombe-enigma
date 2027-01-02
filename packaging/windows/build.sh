#!/bin/sh
# One-file Windows executable, built from Linux with Wine.
# Usage, from the project root: build.sh PYTHON_DIR   (see setup-python.sh)
set -eu
d=$(realpath "$1")
export WINEPREFIX="${WINEPREFIX:-$d/prefix}" WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml,winemenubuilder.exe=d"
export PYTHONHASHSEED=1 SOURCE_DATE_EPOCH=315532800
unset DISPLAY WAYLAND_DISPLAY
wine "$d/tools/python.exe" -m PyInstaller --noconfirm --clean --onefile --name bombe-enigma \
    --add-data "../corpus.txt;." --distpath dist --workpath build --specpath build \
    --log-level WARN bombe.py
