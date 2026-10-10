# MinGW-w64 i686 toolchain for cross-compiling TFS to Windows 32-bit.
# Targets Windows 7+ via _WIN32_WINNT=0x0601.
# Used as VCPKG_CHAINLOAD_TOOLCHAIN_FILE so vcpkg's own toolchain picks up
# the cross compiler (vcpkg calls include() on this file).

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR X86)

set(CMAKE_C_COMPILER i686-w64-mingw32-gcc)
set(CMAKE_CXX_COMPILER i686-w64-mingw32-g++)
set(CMAKE_RC_COMPILER i686-w64-mingw32-windres)

# Windows 7 is the minimum supported target (0x0601).
add_definitions(-D_WIN32_WINNT=0x0601)
add_compile_definitions(_WIN32_WINNT=0x0601)

# Don't try to run cross-compiled test binaries on the build host.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# Abseil (via protobuf) needs pthreads for thread_identity.
set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -pthread")
set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} -pthread")
