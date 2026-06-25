#!/usr/bin/env bash
set -euo pipefail

mkdir -p sim/build

iverilog -g2012 \
  -o sim/build/top_module_tb.vvp \
  rtl/*.v \
  tb/top_module_tb.v

vvp sim/build/top_module_tb.vvp
