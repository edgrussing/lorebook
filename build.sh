#!/bin/sh
# Builds the page (WebAssembly), the server and the public demo.
set -e
cd "$(dirname "$0")"
page() { blood build "$1" -o "$2" --emit cdylib --target wasm32-unknown-unknown --opt z --lto full; }
page page.wasm.bw_call web/page.wasm
blood build lorebook.main --release -o lorebook
rm -rf web/demo
./lorebook demo
cp -r web/fonts web/icons web/style.css web/sample.json web/licenses.txt web/demo/
page page.demo_wasm.bw_call web/demo/page.wasm
gzip -9 -k -n web/demo/page.wasm web/demo/rules.json
