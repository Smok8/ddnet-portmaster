#!/bin/bash
set -e
cd "$(dirname "$0")/.."
export PATH="$HOME/.cargo/bin:$PATH"
export CC_aarch64_unknown_linux_gnu="$HOME/workspace/portmaster-witchblast/work/cross-bin-jammy/aarch64-cc"
export CXX_aarch64_unknown_linux_gnu="$HOME/workspace/portmaster-witchblast/work/cross-bin-jammy/aarch64-cxx"
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER="$HOME/workspace/portmaster-witchblast/work/cross-bin-jammy/aarch64-cc"
cmake -S src -B work/build-h700 -G "Unix Makefiles" \
  -DCMAKE_TOOLCHAIN_FILE="$PWD/work/toolchain-h700.cmake" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_RUST_COMPILER_TARGET=aarch64-unknown-linux-gnu \
  -DH700_GLES=ON -DVULKAN=OFF -DVIDEORECORDER=OFF -DTOOLS=OFF \
  -DAUTOUPDATE=OFF -DINFORM_UPDATE=OFF -DDOWNLOAD_GTEST=OFF \
  -DPREFER_BUNDLED_LIBS=OFF -DCLIENT=ON -DSERVER=ON \
  -DCMAKE_PREFIX_PATH="$PWD/work/prefix;$PWD/work/deps;$PWD/work/stubs" \
  -DPKG_CONFIG_EXECUTABLE=/bin/false
cmake --build work/build-h700 -j4 --target DDNet DDNet-Server
ls -la work/build-h700/DDNet work/build-h700/DDNet-Server
file work/build-h700/DDNet work/build-h700/DDNet-Server
