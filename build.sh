#!/bin/sh
set -eu
cd "$(dirname "$0")"
here=$PWD
cd "${ALIEN_DIR:-../alien}"
build/alien --target wasm32-web --lib -O2 --wasm-compact --wasm-strip \
  --wasm-no-eh --wasm-no-simd --wasm-no-tail-call \
  --file "$here/cube.aln" --out-obj "$here/cube.wasm"
