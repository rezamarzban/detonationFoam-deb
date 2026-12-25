#!/bin/bash
# clean ubuntu:20.04: install both packages and run the smoke test
export DEBIAN_FRONTEND=noninteractive
apt-get update && apt-get install -y /work/out/*.deb || exit 1
bash /work/tests/smoke.sh /work/out/smoke
for t in blockMesh solver_serial solver_parallel; do
    awk -F'\t' -v t=$t '$1==t && $2==0 {ok=1} END {exit !ok}' /work/out/smoke/results.tsv || { echo "FAILED: $t"; exit 1; }
done
