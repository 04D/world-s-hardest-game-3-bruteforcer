#!/bin/sh
# x86-64 with SSE float math; -ffp-contract=off keeps float products un-fused (required for exactness)
set -e
cd "$(dirname "$0")"
${CXX:-g++} -O2 -ffp-contract=off -std=c++17 flash.cpp level.cpp bf.cpp whg2.cpp bf2.cpp whg3.cpp bf3.cpp main.cpp -o whgbf -pthread
echo built ./whgbf
