#!/usr/bin/env bash
# Qwen3-1.7B fully on the Hexagon NPU (HTP0), tuned on this tablet.
# Measured (llama-cli, n=24): ~180 t/s prompt, ~40-48 t/s generation with
# -t 8 -b 256 -ub 64.
# Coherence: the HMX matmul path and FLASH_ATTN_EXT produce garbage on
# Hexagon v73 in this runtime (perplexity ~3.1e6 vs 1.92), so matmuls are
# forced onto HVX (GGML_HEXAGON_MM_SELECT=1) and flash attention is off.
# usage: qwen-htp.sh [cli|server] [extra llama args...]
set -Eeuo pipefail
mode=${1:-cli}; shift || true
rt=$HOME/npu-runtime/llama-b13548
model=$HOME/Models/Qwen3-1.7B-Q4_0.gguf
export LD_LIBRARY_PATH=$rt/lib
# the CDSP loads its shell by relative name from this search path
export ADSP_LIBRARY_PATH="/usr/lib/dsp/cdsp;$rt/lib"
export GGML_HEXAGON_MM_SELECT=1
common=(-m "$model" --device HTP0 -ngl 99 -t 8 -b 256 -ub 64 -fa off)
case $mode in
  cli)    exec "$rt/bin/llama-cli"    "${common[@]}" "$@" ;;
  server) exec "$rt/bin/llama-server" "${common[@]}" "$@" ;;
  *) echo "usage: $0 [cli|server] [args...]" >&2; exit 2 ;;
esac
