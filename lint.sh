#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")"
shopt -s globstar

verilator --lint-only --top-module wallywrapper \
  -Iconfig/shared -Iconfig/rv32imc \
  -Wall -Wno-UNUSEDSIGNAL -Wno-VARHIDDEN -Wno-GENUNNAMED -Wno-PINCONNECTEMPTY \
  src/cvw.sv testbench/wallywrapper.sv src/*/**/*.sv
