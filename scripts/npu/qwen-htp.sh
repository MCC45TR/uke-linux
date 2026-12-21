#!/usr/bin/env bash
# Qwen3-1.7B fully on the Hexagon NPU (HTP0), tuned on this tablet.
# Measured (llama-cli, n=24): ~227 t/s prompt, ~40 t/s generation with -t 8 -b 256.
# Notes: the extra GGML_HEXAGON_* tuning flags were all neutral or worse;
# only the library paths matter.
# usage: qwen-htp.sh [cli|server] [extra llama args...]
set -Eeuo pipefail
mode=${1:-cli}; shift || true
rt=$HOME/npu-runtime/llama-b13548
model=$HOME/Models/Qwen3-1.7B-Q4_0.gguf
export LD_LIBRARY_PATH=$rt/lib
# the CDSP loads its shell by relative name from this search path
export ADSP_LIBRARY_PATH="/usr/lib/dsp/cdsp;$rt/lib"
case $mode in
  cli)    exec "$rt/bin/llama-cli"    -m "$model" --device HTP0 -ngl 99 -t 8 -b 256 "$@" ;;
  server) exec "$rt/bin/llama-server" -m "$model" --device HTP0 -ngl 99 -t 8 -b 256 "$@" ;;
  *) echo "usage: $0 [cli|server] [args...]" >&2; exit 2 ;;
esac
