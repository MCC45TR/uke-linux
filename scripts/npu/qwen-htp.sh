#!/usr/bin/env bash
# Qwen3-1.7B on Hexagon v73. Keep flash attention on HVX.
set -euo pipefail
mode=${1:-cli}
if (( $# )); then shift; fi
case $mode in
    cli|server) ;;
    *) echo "usage: $0 [cli|server] [llama arguments...]" >&2; exit 2 ;;
esac
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
"$here/check-htp.sh" >&2
rt=${UKE_LLAMA_DIR:-$HOME/npu-runtime/llama-b13548}
model=${UKE_MODEL:-$HOME/Models/Qwen3-1.7B-Q4_0.gguf}
[[ $rt == /* && $rt != *[:\;]* && -d $rt/lib && -x $rt/bin/llama-$mode ]] ||
    { echo "Set UKE_LLAMA_DIR to an absolute llama.cpp runtime directory." >&2; exit 1; }
[[ -f $model && -r $model && -s $model ]] || { echo "Set UKE_MODEL to a readable GGUF file." >&2; exit 1; }
export LD_LIBRARY_PATH="$rt/lib"
export ADSP_LIBRARY_PATH="/usr/lib/dsp/cdsp;$rt/lib"
export GGML_HEXAGON_FA_SELECT=1 GGML_HEXAGON_MM_SELECT=3
exec "$rt/bin/llama-$mode" -m "$model" --device HTP0 -ngl 99 -t 8 -b 256 -ub 64 -fa on "$@"
