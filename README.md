
# TinyOS
Alpine Linux (musl + BusyBox userland) booting into Openbox.
Apps: Chromium, PCManFM (files), st (terminal). Runs entirely from RAM.

## Build
Requires Docker + internet:   ./build.sh      -> out/alpine-tiny-*.iso
Change release:               ALPINE_VER=3.23 ./build.sh

## Run
qemu-system-x86_64 -m 2G -enable-kvm -cdrom out/*.iso -vga std
Or write to USB: sudo dd if=out/*.iso of=/dev/sdX bs=4M status=progress

## Use
Auto-logs in as "user" and starts X. Right-click the desktop for the menu
(Terminal / Files / Web Browser / Reboot / Power off). Wired DHCP on eth0.
Give it 2 GB RAM or more for Chromium.

## Customize
Edit the package list in BOTH mkimg.tiny.sh and genapkovl-tiny.sh.
Drop `chromium` (and use `netsurf` or `dillo`) to shrink the ISO from ~400 MB to ~150 MB.
