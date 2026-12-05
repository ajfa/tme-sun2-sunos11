# tme-sun2-sunos11

SunOS 1.1 (April 1984) on an emulated Sun-2/120, on Linux and natively on
Windows. Three patches to [tme-rp](https://github.com/rpajarola/tme) 1.0.0,
Rico Pajarola's fork of TME, The Machine Emulator by Matt Fredette, plus the
scripts to build it and to make a self-contained Windows pack.

Unpatched, tme-rp 1.0.0 boots SunOS 2.0, 3.2 and 4.0.3 on its Sun-2, but
SunOS 1.1 crashes the emulator while the kernel loads.

## What the patches do

| Patch | What it fixes |
|---|---|
| `0001-sun-sc-fix-dma-for-sunos-1.1.patch` | The Sun "sc" SCSI Multibus board. SunOS 1.1 loads the DMA address register with the full DVMA virtual address (`0xf0xxxx`); the Multibus has 20 address lines, so the card now drives only the low 20 bits. The DMA path for TLB entries without fast access also pointed at `TME_EMULATOR_OFF_UNDEF + address` instead of the card's internal buffer, which crashed `tmesh` in `_tme_scsi_bus_cycle()`. |
| `0002-display-keep-monochrome-screens-readable.patch` | The display halved the framebuffer whenever it covered 70% or more of the host's work area, dropping every other row and column; on a 1-bit bwtwo that makes text unreadable. Now it never halves automatically, the GTK window can be resized, and the framebuffer is painted scaled to the window: pixel for pixel at whole-number scales, filtered when smaller. |
| `0003-windows-native-build.patch` | Builds `tmesh.exe` with MSYS2 MINGW64: a `poll()` for Windows in the event layer, `fmemopen`/`pread`/`pwrite`/`random` substitutes, binary-mode files, and a serial port element that accepts pipes and files. |

## Tested

On the Micropolis 1355 images by Walter Belgers (not included, see below), with
the Sun-2 Multibus PROM rev R, each boot reaching multi-user, a root login, `df`,
and a file copied on disk and compared:

| SunOS | Linux (serial console) | Windows 11 (`tmesh.exe`) |
|---|---|---|
| 1.1 | yes | yes, serial console, and the GTK display through GTK's broadway backend |
| 2.0 | yes | not tried |
| 3.2 | yes | not tried |
| 4.0.3 | yes | not tried |

On Linux, SunWindows (`suntools`) on SunOS 1.1 also ran with the mouse: the
Root Mgr menu, a Shell Tool, and Exit. The display was checked from 800x600 to
2560x1440.

## Not included

SunOS and the Sun-2 PROM are Sun Microsystems software. You need:

- `micropolis1355-sun2-sunos1.1.img`, from Walter Belgers' sun2 SunOS
  collection (2019);
- `sun2-multi-rev-R.bin`, the Sun-2 Multibus boot PROM, revision R.

The IDPROM file is created on the first run.

## Building on Linux

```sh
scripts/build-linux.sh "$PWD/inst"
```

It downloads `tme-1.0.0.tar.gz` from the tme-rp releases, checks its SHA-256,
applies the patches and installs into the given prefix. Needs gcc, make,
pkg-config, curl and the GTK 3 and SDL2 development packages.

## Building on Windows

In an MSYS2 MINGW64 shell:

```sh
pacman -S --needed make patch curl mingw-w64-x86_64-gcc mingw-w64-x86_64-pkgconf \
    mingw-w64-x86_64-gtk3 mingw-w64-x86_64-SDL2
scripts/build-windows.sh
SUNOS11_DISK=/path/to/micropolis1355-sun2-sunos1.1.img \
SUN2_PROM=/path/to/sun2-multi-rev-R.bin scripts/make-pack.sh
```

The pack has `SunOS-1.1.cmd`, the emulator with its DLLs and the GTK data it
needs, and the machine; it runs on a Windows without MSYS2. Its `README.txt`
explains how to use it.

## Running

`machine/SUN2-SUNOS11` describes a Sun-2/120 with 4 MB, the bwtwo display with a
type 2 keyboard and a mouse, and the disk as SCSI target 0. Put the disk
(`sunos11-disk.img`) and the PROM next to it and run, from that directory:

```sh
TME_MODULE_PATH=/path/to/inst/lib /path/to/inst/bin/tmesh SUN2-SUNOS11
```

Log in as `root` (no password) and type `suntools` for SunWindows. The
SunWindows programs live in `/usr/suntool`, which root's path on the original
disk image lacks; add it once, and every later login (and every Shell Tool) has
it:

```
echo 'set path=($path /usr/suntool)' >> /.cshrc
```

Hold the right button on the background for the Root Mgr menu. Ctrl+Shift+Alt
releases the mouse. Shut down with `sync` and `/etc/halt`, then Screen, Quit.

Use a US keyboard layout on the host: the Sun-2 keyboard is a US one, and with
other layouts some symbols arrive wrong.

## License

BSD 4-clause, the same license as TME. See `LICENSE` and `NOTICE.md`.

## AI assistance

Written with the help of Claude (Anthropic).
