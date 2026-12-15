#!/bin/bash
# Rebuild the kernel in WSL with the FT8719 touch driver in the build.
cd /root/hackios || exit 1
export THEOS=/root/theos
export PATH=/root/hackios/xnu-deps/host/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
rm -f /root/hackios/xnu-src/xnu-8796.121.2/BUILD/obj/DEVELOPMENT_ARM64_BCM2837/bsd/dev/redwood_ft8719.o
bash xnu-build.sh -j"$(nproc)" -k BUILD_DSYM=0
echo "BUILD EXIT $?"
ls -l /root/hackios/xnu-src/xnu-8796.121.2/BUILD/obj/DEVELOPMENT_ARM64_BCM2837/bsd/dev/redwood_ft8719.o
ls -l /root/hackios/xnu-src/xnu-8796.121.2/BUILD/obj/DEVELOPMENT_ARM64_BCM2837/mach.development.bcm2837
