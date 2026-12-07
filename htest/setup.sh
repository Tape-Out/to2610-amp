#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
K=$(realpath "$1")
H=$(realpath "$2")/third_party/hazard3/hdl
rm -rf build/src
mkdir -p build
bash "$K/htest/setup.sh" > /dev/null
cp -r "$K/build/src" build/src
patch -s -p1 -d build < patch/amp.patch
cp hwsrc/*.v build/src/
mkdir -p build/src/hazard3
cp -r "$H"/*.v "$H"/*.vh "$H"/arith build/src/hazard3/
rm -f build/src/hazard3/hazard3_cpu_2port.v
echo "build/src：$(find build/src -name '*.v' -o -name '*.sv' | wc -l) 个源文件"
