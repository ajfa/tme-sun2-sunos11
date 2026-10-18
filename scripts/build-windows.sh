#!/bin/bash
# Build a native Windows tmesh.exe from tme-rp 1.0.0 with the patches in ../patches.
# Run from an MSYS2 MINGW64 shell:
#   pacman -S --needed make patch curl mingw-w64-x86_64-gcc mingw-w64-x86_64-pkgconf \
#             mingw-w64-x86_64-gtk3 mingw-w64-x86_64-SDL2
#   scripts/build-windows.sh
# The result is $WORK/build/tmesh/tmesh.exe, with every module built in (--disable-shared).
set -e
TOP=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$TOP/work-windows}
URL=https://github.com/rpajarola/tme/releases/download/v1.0.0/tme-1.0.0.tar.gz
SHA256=ebc1ee6a0b27c5f4c5305a33919f0dd30159dc05c62efb24a02431907f292fb4

[ "$MSYSTEM" = MINGW64 ] || { echo "run this from an MSYS2 MINGW64 shell"; exit 1; }
mkdir -p "$WORK" && cd "$WORK"
[ -f tme-1.0.0.tar.gz ] || curl -fsSLO "$URL"
echo "$SHA256  tme-1.0.0.tar.gz" | sha256sum -c -
[ -d tme-1.0.0 ] && { echo "$WORK/tme-1.0.0 already exists; remove it first"; exit 1; }
tar xzf tme-1.0.0.tar.gz
cd tme-1.0.0
for p in "$TOP"/patches/0*.patch; do echo "applying $(basename "$p")"; patch -p1 -s < "$p"; done
touch aclocal.m4; sleep 1; touch configure config.h.in; find . -name Makefile.in -exec touch {} +

mkdir -p "$WORK/build" && cd "$WORK/build"
"$WORK/tme-1.0.0/configure" --disable-warnings --disable-nat --disable-recode \
    --enable-hosts=gtk --disable-shared --enable-static
make -j4
ls -la tmesh/tmesh.exe
