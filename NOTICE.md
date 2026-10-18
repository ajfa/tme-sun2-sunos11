# Notice

## TME and tme-rp

The patches in `patches/` change files of TME, The Machine Emulator, which is
Copyright (c) Matt Fredette and distributed under a BSD 4-clause license (the
`COPYING` file in the TME source). This product includes software developed by
Matt Fredette.

They apply to tme-rp 1.0.0, Rico Pajarola's fork of TME
(<https://github.com/rpajarola/tme>), which continues the Phabrics line of TME
by Ruben Agin. `machine/sun-keyboards.txt` and `machine/my-sun-macros.txt` are
copied unchanged from TME.

## SunOS and the Sun-2 PROM

SunOS and the Sun-2 boot PROM are software of Sun Microsystems. This repository
does not contain them, and the scripts do not download them. The tests used the
Micropolis 1355 disk images made by Walter Belgers in 2019, which hold
SunOS 1.1, 2.0, 3.2 and 4.0.3 for the sun2 architecture.

## Windows packs

A Windows pack made with `scripts/make-pack.sh` also carries GTK 3, GLib, Cairo,
Pango and their dependencies, as built by MSYS2. Each is under its own license,
mostly the LGPL; their sources are available from the MSYS2 project
(<https://packages.msys2.org>).
