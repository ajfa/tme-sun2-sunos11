#!/bin/bash
# Make a self-contained Windows pack: tmesh.exe, its DLLs, the GTK data it needs, the machine
# description, and the SunOS 1.1 disk and Sun-2 PROM that you supply.  Run from MSYS2 MINGW64:
#   SUNOS11_DISK=path/to/micropolis1355-sun2-sunos1.1.img SUN2_PROM=path/to/sun2-multi-rev-R.bin \
#     scripts/make-pack.sh [PACK-DIR]
set -e
TOP=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$TOP/work-windows}
P=${1:-$TOP/SunOS-1.1-Sun2}
M=${MINGW_PREFIX:-/mingw64}
L=lib/gdk-pixbuf-2.0/2.10.0
: "${SUNOS11_DISK:?set SUNOS11_DISK to the SunOS 1.1 disk image}"
: "${SUN2_PROM:?set SUN2_PROM to the Sun-2 Multibus PROM (sun2-multi-rev-R.bin)}"
[ -e "$P" ] && { echo "$P already exists"; exit 1; }
[ -f "$WORK/build/tmesh/tmesh.exe" ] || { echo "no $WORK/build/tmesh/tmesh.exe; run scripts/build-windows.sh first"; exit 1; }

mkdir -p "$P/tme/bin" "$P/tme/share/glib-2.0/schemas" "$P/tme/$L/loaders" "$P/machine"
bash "$TOP/scripts/collect-dlls.sh" "$WORK/build/tmesh/tmesh.exe" "$P/tme/bin" > /dev/null
# GSettings schemas: GTK's file chooser (Media menu) aborts without them
cp "$M/share/glib-2.0/schemas/gschemas.compiled" "$P/tme/share/glib-2.0/schemas/"
# the PNG pixbuf loader: GTK aborts the first time it needs an icon without it
cp "$M/$L/loaders/libpixbufloader-png.dll" "$P/tme/$L/loaders/"
bash "$TOP/scripts/collect-dlls.sh" "$P/tme/$L/loaders/libpixbufloader-png.dll" "$P/tme/bin" > /dev/null
{ printf '# GdkPixbuf Image Loader Modules file\n\n'
  awk 'BEGIN{RS="";ORS="\n\n"} /^"lib.*pixbufloader-png/' "$M/$L/loaders.cache"; } > "$P/tme/$L/loaders.cache"
cp "$WORK/tme-1.0.0/COPYING" "$P/tme/COPYING-tme.txt"

cp "$TOP"/machine/* "$P/machine/"
cp "$SUNOS11_DISK" "$P/machine/sunos11-disk.img"
cp "$SUN2_PROM" "$P/machine/sun2-multi-rev-R.bin"
for f in SunOS-1.1.cmd README.txt; do sed 's/$/\r/' "$TOP/pack/$f" > "$P/$f"; done
du -sh "$P"
