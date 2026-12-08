#!/bin/bash -ex
DIRS="hello-world kv-store llm now outbound-http redis variables"
for i in ${DIRS}; do
    pushd $i > /dev/null
    moon update && rm -rf _build target
    moon fmt && moon info
    # As of moonc v0.6.31+b5b06ff93, `--target native` no longer works.
    # moon test --target all
    # moonc v1.0.0-rc2 ICEs when linking a wasm-gc artifact (or test harness)
    # for these foreign_library packages, so only type-check that backend.
    # wasm is the target Spin actually runs.
    # moon test -j 12 --target wasm-gc --deny-warn
    moon check -j 12 --target wasm-gc --deny-warn
    moon test -j 12 --target wasm --deny-warn
    popd > /dev/null
done
