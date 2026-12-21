# Hexagon HTP on Uke

These optional scripts run an existing Snapdragon build of llama.cpp on the
POCO Pad X1 or Xiaomi Pad 7. They do not install firmware or change permissions,
modules or remote processor state. Run them from this directory as the user
who will run inference.

## Prerequisites

- A running Uke CDSP with the non-secure FastRPC node and system DMA heap
  accessible to your account. If preflight fails, check the installed kernel,
  matching firmware and session permissions. Do not grant global access to
  FastRPC devices.
- The matching FastRPC shell at `/usr/lib/dsp/cdsp/fastrpc_shell_unsigned_3`.
  Use a shell from the same stock firmware build as the CDSP. File presence
  alone cannot establish this match. If the origin is unknown, stop here.
- [llama.cpp b13548](https://github.com/ggml-org/llama.cpp/releases/tag/b13548)
  with the v73 Hexagon backend, its executables under `bin/`, libraries under
  `lib/`, and a local Qwen3 1.7B Q4_0 model.

```sh
export UKE_LLAMA_DIR="$HOME/npu-runtime/llama-b13548"
export UKE_MODEL="$HOME/Models/Qwen3-1.7B-Q4_0.gguf"
./check-htp.sh
./htp-smoke-test.sh
./qwen-htp.sh cli
./qwen-htp.sh server --host 127.0.0.1 --port 8080
```

The launcher uses a semicolon between the CDSP and runtime search paths.
It selects HTP0 with 99 offload layers, eight CPU threads, batch 256,
microbatch 64, flash attention on HVX (`FA_SELECT=1`) and automatic matrix
kernel selection (`MM_SELECT=3`). Additional llama.cpp arguments may change
these defaults.

The smoke test checks the b13548 session log, full layer offload and a sample
answer. It cannot establish numerical accuracy, throughput or absence of
CPU work. Compare output against a CPU reference before relying on a new
runtime, model or firmware combination. Run `./test-htp.sh` on a development
host for hardware-independent launcher tests.

Based on [saksham-991's Xiaomi Pad 7 report](https://github.com/MCC45TR/uke-linux/issues/24).
