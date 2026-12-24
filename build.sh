#!/bin/sh
clear
echo ""
echo "- Date : $(date)"
echo "   ____ ___  __  __ ____  _   _     _____ ____  "
echo "  / ___/ _ \|  \/  |  _ \| | | |   | ____|  _ \ "
echo " | |  | | | | |\/| | |_) | | | |   |  _| | |_) |"
echo " | |__| |_| | |  | |  __/| | | |___| |___|  _ < "
echo "  \____\___/|_|  |_|_|   |_| |_____|_____|_| \_\ "
echo "               Kernel Builder by @Jonjeexe                  "
echo ""

echo "###########################"
echo "# SET ENVIRONMENT VARIABLES"
echo "###########################"
export ARCH=arm64
export CLANG_TRIPLE=aarch64-linux-gnu-
export CROSS_COMPILE=${CLANG_TRIPLE}
export CROSS_COMPILE_ARM32=arm-linux-gnueabi-

# Kbuild identity
export KBUILD_BUILD_HOST="Ubuntu"
export KBUILD_BUILD_USER="@Jonjeexe"

echo "Variables Set. Host: $KBUILD_BUILD_HOST | User: $KBUILD_BUILD_USER"
echo ""

echo "###########################"
echo "# CREATING OUTPUT DIRECTORY"
echo "###########################"
# Ensure the folder belongs to your normal user, not root
mkdir -p out
sleep 1
echo ""

echo "###################################"
echo "# GENERATING .CONFIG FILE FOR MY KERNEL"
echo "###################################"
# Combined into LLVM=1 for standard tool definitions
make O=out ARCH=$ARCH LLVM=1 LLVM_IAS=1 CC="ccache clang" blossom_defconfig
echo ""

echo "#### START KERNEL COMPILING ####"
# -j$(nproc --all) ensures it uses every available CPU thread
make -j$(nproc --all) O=out ARCH=$ARCH \
  LLVM=1 \
  LLVM_IAS=1 \
  CC="ccache clang" \
  CROSS_COMPILE=${CROSS_COMPILE} \
  CROSS_COMPILE_ARM32=${CROSS_COMPILE_ARM32}
