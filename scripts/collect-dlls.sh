#!/bin/bash
# Copy an executable (or DLL) and every MINGW64 DLL it needs, recursively, into a directory.
#   scripts/collect-dlls.sh FILE OUT-DIR
EXE=$1; OUT=$2; M=${MINGW_PREFIX:-/mingw64}/bin
mkdir -p "$OUT"; cp "$EXE" "$OUT/"
todo=("$OUT/$(basename "$EXE")"); seen=" "
while [ ${#todo[@]} -gt 0 ]; do
  f=${todo[0]}; todo=("${todo[@]:1}")
  for d in $(objdump -p "$f" | sed -n 's/^\s*DLL Name: //p' | tr -d '\r'); do
    case "$seen" in *" ${d,,} "*) continue;; esac
    seen="$seen${d,,} "
    if [ -f "$M/$d" ]; then cp "$M/$d" "$OUT/"; todo+=("$OUT/$d"); fi
  done
done
ls "$OUT" | wc -l
