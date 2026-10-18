SunOS 1.1 (Sun Microsystems, April 1984) on an emulated Sun-2/120
=================================================================

A pack for 64-bit Windows 10/11. Nothing to install: the emulator is in
the tme folder.

  SunOS-1.1.cmd   launcher (double-click it)
  README.txt      this file
  machine\        the machine: disk, PROM, configuration
  tme\            the emulator and its libraries


KEYBOARD: USE THE US LAYOUT
---------------------------

The Sun-2 has a US keyboard. With another Windows layout some symbols
arrive wrong (on a Latin American layout, Shift+7 gives  ?  instead of
/ ). Switch Windows to "English (United States)" (Windows + Space)
while you use it.


STEP BY STEP
------------

1. Unzip the pack into a folder (don't run it from inside the zip) and
   double-click SunOS-1.1.cmd. A console window titled "DO NOT CLOSE
   THIS WINDOW" opens; closing it powers the Sun off at once.

2. The Sun's window opens with "Screen" and "Media" menus: the Sun-2
   bwtwo monochrome display, 1152 x 900. If it fits on your monitor it
   opens at full size; if not, scaled down and smoothed. Drag its edge
   to resize it.

3. After the PROM self test and the boot messages, in about 5 to 10
   seconds:
     noname login:

4. Click inside the window to give it the keyboard, and type
     root   and Enter     (no password)

5. Try  ls -l /   df   ps ax


SUNWINDOWS (suntools)
---------------------

1. As root, type   suntools
   If it says "Command not found", root's path lacks /usr/suntool on
   this disk; add it once with
     echo 'set path=($path /usr/suntool)' >> /.cshrc
   and log in again.
   In about 30 seconds the screen fills with a gray pattern and an
   arrow. A white strip with the console stays at the bottom.

2. Click inside the window so the mouse belongs to the Sun (the status
   bar says "Mouse is on"). Move slowly: the Sun's pointer moves faster
   than yours.

3. On the gray background, HOLD the RIGHT button: the Root Mgr menu
   appears (New Shell, New Graphics, Exit, ReDisplay All). Without
   releasing, move into the menu (a little right, then down) and
   release on an item. New Shell opens a "Shell Tool 1.1".

4. To leave suntools: right button on the gray background, Exit, then
   press the LEFT button to confirm.

5. Ctrl + Shift + Alt releases the mouse back to Windows.


SHUTTING DOWN
-------------

1. At the noname# prompt type   sync   and then   /etc/halt
2. Menu Screen, Quit, and confirm with Quit.

If you skip step 1, SunOS checks the disk (fsck) on the next boot.


MESSAGES THAT LOOK WORSE THAN THEY ARE
--------------------------------------

- "TOD clock not initialized", "clock lost NN days", "TOD chip has gone
  berserk": the emulated clock doesn't match the disk's date.
- "sd1 at sc0 slave 1", "st0 at sc0 slave 32": the GENERIC kernel lists
  disks and a tape that aren't there.
- fsck messages such as "INCORRECT BLOCK COUNT ... (CORRECTED)" after a
  shutdown without sync: the automatic repair of the disk.


Your work is saved in machine\sunos11-disk.img. Unzip the pack again to
start over.

TME is Copyright Matt Fredette, under a BSD license (tme\COPYING-tme.txt).
SunOS and the Sun-2 PROM are Sun Microsystems software and are not part
of the tme-sun2-sunos11 repository.
