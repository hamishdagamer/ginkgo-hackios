#!/bin/bash
# ginkgo: UEFI + loader + kernel + the RAM part of a flash boot; the root is the iOS volume in darwin.
# usage: ginkgo-img.sh SECONDS "EXTRA ARGS"
set -e
cd "$(dirname "$0")/.."
source common/devices/ginkgo.conf
SECS=${1:-300}
ARGS=${2:-"-v $BOOTARGS"}
CMD="$ARGS ufs=2 root_apfs=ufs_darwin loader_return_after=$SECS epoch=$(date +%s)"
K=xnu-src/xnu-8796.121.2/BUILD/obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837
FD=Mu-Silicium/Build/ginkgoPkg/RELEASE_CLANGPDB/FV/SILICIUM_UEFI.fd
LOADER_BASE=$LOADER_BASE xnuloader/build.sh > /dev/null
xnuloader/mkpayload.py -o out/ginkgo-payload.bin loader.efi=xnuloader/loader.efi kernel=$K \
	ramdisk=userland/root.apfs resident=userland/flashboot.apfs --cmdline "$CMD"
UEFI_TARGET=$UEFI_TARGET UEFI_FD=$FD FD_BASE=$FD_BASE FD_SIZE=$FD_SIZE \
	PAYLOAD_BASE=$PAYLOAD_BASE BOOT_HEADER=$BOOT_HEADER TEXT_OFFSET=$TEXT_OFFSET \
	python3 mkxnuimg.py --mode RELEASE -p out/ginkgo-payload.bin -o out/ginkgo-boot.img > /dev/null
sha256sum out/ginkgo-boot.img | cut -c1-16
echo "cmdline: $CMD"
