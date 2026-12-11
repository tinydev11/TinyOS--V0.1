#!/bin/sh
# Builds tinyos.iso using Docker. Needs internet (downloads Alpine packages).
set -eu
cd "$(dirname "$0")"
ALPINE_VER="${ALPINE_VER:-3.22}"
mkdir -p out

docker run --rm -e ALPINE_VER="$ALPINE_VER" \
  -v "$PWD":/work:ro -v "$PWD/out":/out \
  alpine:"$ALPINE_VER" sh -eu -c '
    apk add --no-cache alpine-sdk alpine-conf xorriso squashfs-tools \
        grub grub-efi mtools dosfstools syslinux sudo git
    adduser -D -G abuild build
    echo "build ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/build
    chown build /out
    su build -c "
      set -eu
      abuild-keygen -ain -q
      git clone --depth=1 -b ${ALPINE_VER}-stable https://gitlab.alpinelinux.org/alpine/aports.git ~/aports
      cp /work/mkimg.tiny.sh /work/genapkovl-tiny.sh ~/aports/scripts/
      chmod +x ~/aports/scripts/genapkovl-tiny.sh
      cd ~/aports/scripts
      sh mkimage.sh --tag tiny --outdir /out --arch x86_64 --profile tiny \
        --repository https://dl-cdn.alpinelinux.org/alpine/v${ALPINE_VER}/main \
        --repository https://dl-cdn.alpinelinux.org/alpine/v${ALPINE_VER}/community
    "
  '
echo; ls -lh out/*.iso
echo "Test:  qemu-system-x86_64 -m 2G -enable-kvm -cdrom out/*.iso -vga std"
