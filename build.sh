#!/bin/sh
set -e

: "${CLANG_DIR:=$PWD/../toolchains/clang-r353983c/bin}"
: "${GCC64_DIR:=$PWD/../toolchains/gcc64/bin}"
: "${GCC32_DIR:=$PWD/../toolchains/gcc32/bin}"
: "${PYTHON2_BIN:=python2}"

export PATH="$CLANG_DIR:$GCC64_DIR:$GCC32_DIR:$PATH"

make CONFIG_SHELL=/bin/sh O=out ARCH=arm64 SUBARCH=arm64 \
    TARGET_PRODUCT=full_oppo6765 HOSTCC="gcc -fcommon" \
    oppo6765_defconfig

make -j"$(nproc)" CONFIG_SHELL=/bin/sh O=out ARCH=arm64 SUBARCH=arm64 \
    TARGET_PRODUCT=full_oppo6765 HOSTCC="gcc -fcommon" \
    CC=clang CLANG_TRIPLE=aarch64-linux-gnu- \
    CROSS_COMPILE=aarch64-linux-android- \
    CROSS_COMPILE_ARM32=arm-linux-androideabi- \
    KBUILD_BUILD_USER=nobody KBUILD_BUILD_HOST=android-build \
    python="$PYTHON2_BIN" Image.gz-dtb
