#!/bin/sh
# Windows Python with numpy and PyInstaller, run through Wine, used by build.sh.
# Usage: setup-python.sh DIR   (needs network, about 60 MB)
set -eu
d=$(realpath -m "$1")
mkdir -p "$d/dl" "$d/prefix"
export WINEPREFIX="$d/prefix" WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml,winemenubuilder.exe=d"
unset DISPLAY WAYLAND_DISPLAY
[ -f "$d/tools/python.exe" ] || {
    curl -sSfL -o "$d/dl/python.zip" https://www.nuget.org/api/v2/package/python/3.13.11
    unzip -q -o "$d/dl/python.zip" 'tools/*' -d "$d"
}
wine "$d/tools/python.exe" -m ensurepip
wine "$d/tools/python.exe" -m pip install --no-warn-script-location numpy==2.3.5 pyinstaller==6.16.0
touch "$d/ready"
