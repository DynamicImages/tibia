#!/bin/bash
# Release-O2 WASM build (reduced memory) of OTClient Redemption.
# Uses -O2 instead of -O3, disables LTO to avoid OOM.
set -euo pipefail

OTC=/home/hatch/workspace/tibia-server/otclient-web
BUILD_DIR="$OTC/build-web-release-o2"
LOGDIR=/home/hatch/workspace/tibia-server/logs
export TMPDIR=/home/hatch/workspace/tibia-server/tmp-emsdk
mkdir -p "$TMPDIR" "$LOGDIR" "$BUILD_DIR"

source /home/hatch/workspace/emsdk/env-3.1.73.sh
export PATH="/home/hatch/workspace/local/bin:$PATH"

echo "=== CONFIGURE (Release-O2) ===" | tee "$LOGDIR/otc-release-o2-configure.log"
cmake -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=/home/hatch/workspace/tibia-server/vcpkg/scripts/buildsystems/vcpkg.cmake \
  -DVCPKG_TARGET_TRIPLET=wasm32-emscripten \
  -DVCPKG_OVERLAY_PORTS="$OTC/browser/overlay-ports" \
  -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE="$EMSCRIPTEN_ROOT/cmake/Modules/Platform/Emscripten.cmake" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_CXX_FLAGS="-O2 -DNDEBUG" \
  -DCMAKE_C_FLAGS="-O2 -DNDEBUG" \
  -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=OFF \
  -B "$BUILD_DIR" -S "$OTC" 2>&1 | tee -a "$LOGDIR/otc-release-o2-configure.log"
echo "CONFIGURE_EXIT: ${PIPESTATUS[0]}" | tee -a "$LOGDIR/otc-release-o2-configure.log"

echo "=== BUILD (single-threaded) ===" | tee "$LOGDIR/otc-release-o2-build.log"
cmake --build "$BUILD_DIR" -- -j1 2>&1 | tee -a "$LOGDIR/otc-release-o2-build.log"
echo "BUILD_EXIT: ${PIPESTATUS[0]}" | tee -a "$LOGDIR/otc-release-o2-build.log"

echo "=== SIZES ===" | tee -a "$LOGDIR/otc-release-o2-build.log"
ls -lh "$BUILD_DIR/bin/" 2>&1 | tee -a "$LOGDIR/otc-release-o2-build.log"
