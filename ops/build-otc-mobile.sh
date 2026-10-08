#!/bin/bash
# Mobile (iOS Safari compatible) WASM build - no pthreads, no SharedArrayBuffer.
# Uses -Os for size, iOS-safe memory limits.
set -euo pipefail

OTC=/home/hatch/workspace/tibia-server/otclient-web
BUILD_DIR="$OTC/build-web-mobile"
LOGDIR=/home/hatch/workspace/tibia-server/logs
export TMPDIR=/home/hatch/workspace/tibia-server/tmp-emsdk
mkdir -p "$TMPDIR" "$LOGDIR" "$BUILD_DIR"

source /home/hatch/workspace/emsdk/env-3.1.73.sh
export PATH="/home/hatch/workspace/local/bin:/usr/bin:$PATH"
export VCPKG_BINARY_SOURCES="clear"  # Disable binary cache (forces rebuild without pthreads)
export CMAKE_MAKE_PROGRAM=/usr/bin/ninja

echo "=== CONFIGURE (Mobile) ===" | tee "$LOGDIR/otc-mobile-configure.log"
cmake -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=/home/hatch/workspace/tibia-server/vcpkg/scripts/buildsystems/vcpkg.cmake \
  -DVCPKG_TARGET_TRIPLET=wasm32-emscripten \
  -DVCPKG_OVERLAY_PORTS="$OTC/browser/overlay-ports" \
  -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE="$EMSCRIPTEN_ROOT/cmake/Modules/Platform/Emscripten.cmake" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_CXX_FLAGS="-Os -DNDEBUG" \
  -DCMAKE_C_FLAGS="-Os -DNDEBUG" \
  -DCMAKE_EXE_LINKER_FLAGS="-sUSE_PTHREADS=0 -sSHARED_MEMORY=0 -sUSE_ZLIB=1 -sINITIAL_MEMORY=268435456 -sMAXIMUM_MEMORY=1073741824 -sALLOW_MEMORY_GROWTH=1" \
  -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=OFF \
  -B "$BUILD_DIR" -S "$OTC" 2>&1 | tee -a "$LOGDIR/otc-mobile-configure.log"
echo "CONFIGURE_EXIT: ${PIPESTATUS[0]}" | tee -a "$LOGDIR/otc-mobile-configure.log"

echo "=== BUILD ===" | tee "$LOGDIR/otc-mobile-build.log"
cmake --build "$BUILD_DIR" -- -j1 2>&1 | tee -a "$LOGDIR/otc-mobile-build.log"
echo "BUILD_EXIT: ${PIPESTATUS[0]}" | tee -a "$LOGDIR/otc-mobile-build.log"

echo "=== SIZES ===" | tee -a "$LOGDIR/otc-mobile-build.log"
ls -lh "$OTC/otclient.wasm" "$OTC/otclient.js" 2>&1 | tee -a "$LOGDIR/otc-mobile-build.log"
