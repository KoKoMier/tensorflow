#!/bin/bash
# Copyright 2017 The TensorFlow Authors. All Rights Reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
# ==============================================================================
#
# Build TensorFlow Lite for Allwinner H3 (Cortex-A7) using OpenWrt toolchain
#

set -x
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TENSORFLOW_DIR="${SCRIPT_DIR}/../../../.."

# OpenWrt toolchain configuration
TOOLCHAIN_BASE="/home/cyh/Flight/openwrt-SingleFlight/build_dir/target-arm_cortex-a7+neon-vfpv4_musl_eabi/openwrt-sdk-sunxi-cortexa7_gcc-11.2.0_musl_eabi.Linux-x86_64/staging_dir"
TOOLCHAIN_BIN="${TOOLCHAIN_BASE}/toolchain-arm_cortex-a7+neon-vfpv4_gcc-11.2.0_musl_eabi/bin"

# Export PATH to include the toolchain
export PATH="${TOOLCHAIN_BIN}:${PATH}"

# Set STAGING_DIR (required by OpenWrt toolchain)
export STAGING_DIR="${TOOLCHAIN_BASE}"

# Verify toolchain is available
if ! command -v arm-openwrt-linux-gcc &> /dev/null; then
    echo "Error: OpenWrt toolchain not found in PATH"
    echo "Expected path: ${TOOLCHAIN_BIN}"
    echo "Please check your toolchain installation."
    exit 1
fi

echo "Using toolchain: $(which arm-openwrt-linux-gcc)"
echo "GCC version: $(arm-openwrt-linux-gcc --version | head -n1)"

# Determine number of parallel jobs based on available memory
FREE_MEM="$(free -m | awk '/^Mem/ {print $2}')"
if [[ "${FREE_MEM}" -gt "2000" ]]; then
  NO_JOB=4
else
  NO_JOB=1
fi

echo "Building with ${NO_JOB} parallel job(s)..."

# Build TensorFlow Lite for H3 target
make -j ${NO_JOB} TARGET=h3 TARGET_ARCH=armv7l -C "${TENSORFLOW_DIR}" -f tensorflow/lite/tools/make/Makefile "$@"

echo ""
echo "Build completed!"
echo "Output library: ${TENSORFLOW_DIR}/tensorflow/lite/tools/make/gen/h3_armv7l/lib/libtensorflow-lite.a"

