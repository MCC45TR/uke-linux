#!/usr/bin/env bash
# A session, full layer offload and a basic answer are separate checks.
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
work=$(mktemp -d)
trap 'find "$work" -depth -delete' EXIT
if ! timeout -k 5s 180s "$here/qwen-htp.sh" cli --single-turn --simple-io \
    --no-display-prompt --temp 0 -n 32 -p 'Name the capital of France. Answer in one word. /no_think' \
    >"$work/answer" 2>"$work/backend"; then
    tail -n 12 "$work/backend" >&2
    exit 1
fi
grep -Eq 'ggml-hex: HTP0 new session : ' "$work/backend" ||
    { echo "Missing HTP0 session evidence." >&2; exit 1; }
grep -Eq 'offloaded ([1-9][0-9]*)/\1 layers to GPU' "$work/backend" ||
    { echo "Full layer offload was not reported." >&2; exit 1; }
grep -iwq Paris "$work/answer" || { echo "Expected Paris in the generated answer." >&2; exit 1; }
echo "HTP0 session, layer offload and sample answer confirmed."
