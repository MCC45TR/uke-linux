#!/usr/bin/env bash
# Host-only tests. Substitute the hardware preflight and llama executables.
set -euo pipefail
cd -- "$(dirname -- "$0")"
work=$(mktemp -d)
trap 'find "$work" -depth -delete' EXIT
export HOME=$work UKE_LLAMA_DIR="$work/runtime dir" UKE_MODEL="$work/model file.gguf"
mkdir -p "$UKE_LLAMA_DIR"/{bin,lib}
printf GGUF > "$UKE_MODEL"
cp qwen-htp.sh htp-smoke-test.sh "$work/"
cat > "$work/check-htp.sh" <<'STUB'
#!/usr/bin/env bash
exit "${CHECK_RC:-0}"
STUB
cat > "$UKE_LLAMA_DIR/bin/llama-cli" <<'STUB'
#!/usr/bin/env bash
set -eu
[[ $GGML_HEXAGON_FA_SELECT == 1 && $GGML_HEXAGON_MM_SELECT == 3 ]]
[[ $ADSP_LIBRARY_PATH == "/usr/lib/dsp/cdsp;$UKE_LLAMA_DIR/lib" ]]
[[ $1 == -m && $2 == "$UKE_MODEL" ]]
shift 2
[[ $* == "--device HTP0 -ngl 99 -t 8 -b 256 -ub 64 -fa on"* ]]
case $CASE in
    cpu) echo Paris; exit 0 ;;
    missing) ;;
    *) echo "ggml-hex: HTP0 new session : session-id 1 domain-id 3" >&2 ;;
esac
echo "load_tensors: offloaded ${LAYERS:-29/29} layers to GPU" >&2
if [[ $CASE == wrong ]]; then echo Rome; else echo Paris; fi
exit "${RUN_RC:-0}"
STUB
chmod +x "$work/check-htp.sh" "$UKE_LLAMA_DIR/bin/llama-cli"
ln -s llama-cli "$UKE_LLAMA_DIR/bin/llama-server"
export CASE=good GGML_HEXAGON_MM_SELECT=2
run="$work/htp-smoke-test.sh"
reject() {
    if "$@" >/dev/null 2>&1; then echo "Unexpected success: $*" >&2; exit 1; fi
}
"$run"
"$work/qwen-htp.sh" server --port 8181 >/dev/null
reject env CASE=cpu "$run"
reject env CASE=missing "$run"
reject env CASE=wrong "$run"
reject env LAYERS=1/29 "$run"
reject env LAYERS=0/0 "$run"
reject env RUN_RC=1 "$run"
reject env CHECK_RC=1 "$run"
reject "$work/qwen-htp.sh" invalid
echo "HTP launcher and smoke checks passed"
