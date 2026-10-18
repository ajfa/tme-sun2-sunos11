#!/bin/bash
# Build tme-rp 1.0.0 with the patches in ../patches, on Linux.
#   scripts/build-linux.sh [PREFIX]        (default PREFIX: ./inst)
# Needs: gcc, make, pkg-config, GTK+ 3 and SDL2 development packages, curl.
set -e
TOP=$(cd "$(dirname "$0")/.." && pwd)
PREFIX=$(realpath -m "${1:-inst}")
WORK=${WORK:-$TOP/work}
URL=https://github.com/rpajarola/tme/releases/download/v1.0.0/tme-1.0.0.tar.gz
SHA256=ebc1ee6a0b27c5f4c5305a33919f0dd30159dc05c62efb24a02431907f292fb4

mkdir -p "$WORK" && cd "$WORK"
[ -f tme-1.0.0.tar.gz ] || curl -fsSLO "$URL"
echo "$SHA256  tme-1.0.0.tar.gz" | sha256sum -c -
[ -d tme-1.0.0 ] && { echo "$WORK/tme-1.0.0 already exists; remove it first"; exit 1; }
tar xzf tme-1.0.0.tar.gz
cd tme-1.0.0
for p in "$TOP"/patches/0*.patch; do echo "applying $(basename "$p")"; patch -p1 -s < "$p"; done
# the patches change configure.ac and configure together; keep make from rerunning autotools
touch aclocal.m4; sleep 1; touch configure config.h.in; find . -name Makefile.in -exec touch {} +

mkdir -p "$WORK/build" && cd "$WORK/build"
"$WORK/tme-1.0.0/configure" --prefix="$PREFIX" --disable-warnings --disable-nat
make -j"$(nproc)"
make install
echo "installed in $PREFIX; run with TME_MODULE_PATH=$PREFIX/lib $PREFIX/bin/tmesh <config>"
