#!/bin/sh
set -eu
cd "$(dirname "$0")"
here=$PWD
cd "${ALIEN_DIR:-../alien}"
build/alien --target wasm32-web --lib -O2 --wasm-compact --wasm-strip \
  --wasm-no-eh --wasm-no-simd --wasm-no-tail-call \
  --file "$here/cube.aln" --out-obj "$here/cube.wasm"
cd "$here"
node --input-type=module <<'JS'
import { readFileSync, writeFileSync } from "node:fs";
const page = readFileSync("page.html", "utf8");
const wasm = readFileSync("cube.wasm").toString("base64");
writeFileSync("index.html", page.replace("WASM_BASE64", wasm));
JS
