#!/bin/sh
# Builds the aarch64 reVC binary in Docker; output: build-arm64/src/reVC
set -e

IMAGE=re3-build:bullseye
ROOT="$(cd "$(dirname "$0")" && pwd)"

docker build --platform linux/arm64 -t "$IMAGE" "$ROOT"

docker run --rm --platform linux/arm64 -v "$ROOT":/src "$IMAGE" sh -c '
    set -e
    cmake -S . -B build-arm64 \
        -DLIBRW_PLATFORM=GL3 -DLIBRW_GL3_GFXLIB=SDL2 -DLIBRW_FORCE_GLES=ON \
        -DREVC_SNES_PAD=ON -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++
    cmake --build build-arm64 -j"$(nproc)"
    strip build-arm64/src/reVC
'

ls -l "$ROOT/build-arm64/src/reVC"
