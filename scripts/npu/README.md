# NPU (Hexagon HTP) bring-up on Xiaomi Pad 7 / SM7675

Status: **working** - Qwen3-1.7B runs fully on HTP0 (~40 t/s generation,
~170-350 t/s prompt processing), including `llama-server`.

Reported by @saksham-991, upstream MCC45TR.

## Symptom

The Hexagon backend enumerates `HTP0` but every session open fails:

```
HTP0 failed to open session : uri file:///libggml-htp-v73.so?...&_dom=cdsp&_session=0 error 0x72
```

`0x72` = no CDSP device: `/dev/fastrpc-cdsp` does not exist because the CDSP
remoteproc never probed.

## Root causes and fixes

1. **Kernel must carry the CDSP stack** for `qcom,cliffs-cdsp-pas`
   (the 7.3.5 source has it; booted as 7.3.5-46).
2. **CDSP firmware** at `qcom/uke/cdsp/` (`cdsp.mdt`, `cdsp.b*`,
   `cdsp_dtb.mdt`, `cdsp_dtb.b*`) - the path the driver requests.
3. **Start the CDSP** (`echo start > /sys/class/remoteproc/remoteprocN/state`).
   Then the rpmsg channels probe and `/dev/fastrpc-cdsp` (+ `-secure`) appear.
4. **FastRPC shells must be discoverable by the DSP.** It loads its shell by
   *relative name* (`fastrpc_shell_unsigned_3`) through the host search path
   (split on `;` in this libcdsprpc). Put the shells from the device's `dsp_a`
   partition at `/usr/lib/dsp/cdsp/` and export
   `ADSP_LIBRARY_PATH="/usr/lib/dsp/cdsp;<ggml lib dir>"`. Firmware and shell
   must be the same build (here `CDSP.HT.3.0-00875.4-LANAI-1`).
   This fixes the remaining `0x80000600` (DSP rejected shell creation).

## Coherence (verified)

Running on HTP0 is not enough - the output must be correct. On Hexagon v73
two accelerated paths compute garbage:

- **FLASH_ATTN_EXT** (`-fa` on, the default in recent builds)
- **HMX matmul** (`GGML_HEXAGON_MM_SELECT` unset)

Measured with `llama-perplexity` on Qwen2.5-0.5B (same text each time):

| configuration | perplexity |
|---|---|
| default (FA on, HMX on) | 3,121,994 |
| `-fa off` (HMX still on) | 3,121,994 |
| `-fa off` + `GGML_HEXAGON_MM_SELECT=1` (HVX) | **1.92** |
| `-fa off` + `GGML_HEXAGON_NHMX=0` (HVX) | **1.92** |

CPU reference on the same text: 1.92. With the two workarounds the model
actually answers ("The capital of France is Paris."), at the cost of HMX
throughput (~48 t/s generation on 0.5B instead of ~90 t/s garbage).
`-ub 64` is coherent and ~50% faster on prompt than the `-ub 4` that was
previously needed; the old `ub>=5 corrupts` limit was the broken FA/HMX path.

## Runtime pieces provided here

- `scripts/npu/setup-htp.sh`: idempotent setup (shells from dsp_a if present,
  udev rule for fastrpc, modules-load for the dma heap, CDSP start).
- `scripts/npu/qwen-htp.sh`: tuned llama launcher (`-t 8 -b 256 -ub 64
  -fa off`, `GGML_HEXAGON_MM_SELECT=1`; see Coherence).
- `scripts/npu/htp-smoke-test.sh`: end-to-end check.

## Verification

- `/dev/fastrpc-cdsp` present; CDSP survives forced stop/start cycles (3x).
- `llama-cli`/`llama-server` on HTP0 at ~40 t/s generation with `-ngl 99`,
  including a ~1600-token prompt (1546 t/s prompt processing).
- Output coherence verified: HTP0 perplexity 1.92 (CPU reference 1.92) with
  `-fa off` + `GGML_HEXAGON_MM_SELECT=1`; correct free-form answers.
