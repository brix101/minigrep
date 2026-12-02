#!/usr/bin/env bash
# Generate samples/big.txt (200,000 lines, gitignored) to see how fast minigrep is.
#   ./samples/make-big.sh && time cargo run --release -- needle samples/big.txt
set -euo pipefail
cd "$(dirname "$0")"
for i in $(seq 1 200000); do
  if (( i % 50000 == 0 )); then
    echo "line $i: here is the needle"
  else
    echo "line $i: just some hay"
  fi
done > big.txt
echo "wrote samples/big.txt ($(wc -l < big.txt | tr -d ' ') lines)"
