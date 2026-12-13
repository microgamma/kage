#!/bin/sh
# Builds the contract and writes the ABI and bytecode kage-chain compiles
# against. CI runs it and fails if the committed copy is stale.
set -eu
cd "$(dirname "$0")/../contracts"
forge build --silent
jq '{abi: .abi, bytecode: {object: .bytecode.object}}' out/Kage.sol/Kage.json > ../crates/kage-chain/abi/Kage.json
