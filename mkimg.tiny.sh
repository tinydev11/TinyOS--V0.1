# mkimage profile: TinyOS (BusyBox + Xorg + Openbox + Chromium + PCManFM + st)
profile_tiny() {
	profile_base
	title="TinyOS"
	desc="Tiny BusyBox desktop"
	profile_abbrev="tiny"
	image_ext="iso"
	arch="x86_64"
	output_format="iso"
	kernel_flavors="lts"
	# KEEP IN SYNC with the world file in genapkovl-tiny.sh
	apks="alpine-base busybox-suid busybox-openrc kbd-bkeymaps kmod mkinitfs
	      linux-lts linux-firmware-none
	      eudev udev-init-scripts udev-init-scripts-openrc dbus dbus-openrc doas
	      xorg-server xinit xsetroot xf86-input-libinput mesa-dri-gallium
	      openbox pcmanfm st ttf-dejavu adwaita-icon-theme chromium"
	apkovl="genapkovl-tiny.sh"
}
