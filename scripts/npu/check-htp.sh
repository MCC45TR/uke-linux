#!/usr/bin/env bash
# Read-only preflight for the Uke CDSP. Never start remote processors here.
set -euo pipefail
fail() { printf 'HTP: %s\n' "$*" >&2; exit 1; }
(( EUID != 0 )) || fail "Run as the unprivileged inference user."
board=/sys/firmware/devicetree/base/compatible
for id in xiaomi,uke qcom,sm7675; do
    grep -Fzxq "$id" "$board" || fail "Expected a Uke SM7675 device."
done
cdsp=
for rp in /sys/class/remoteproc/remoteproc*; do
    [[ -r $rp/name && $(<"$rp/name") == cdsp ]] || continue
    [[ -z $cdsp ]] || fail "Multiple CDSP providers."
    cdsp=$rp
done
[[ -n $cdsp ]] || fail "CDSP provider missing."
[[ $(basename "$(readlink -e "$cdsp/device/driver")") == qcom_cliffs_cdsp_pas ]] ||
    fail "Unexpected CDSP driver."
[[ $(<"$cdsp/firmware") == qcom/uke/cdsp/cdsp.mdt ]] || fail "Unexpected CDSP firmware."
[[ $(<"$cdsp/state") == running ]] || fail "CDSP is offline."
rpc=/dev/fastrpc-cdsp
for node in "$rpc" /dev/dma_heap/system; do
    [[ -c $node && ! -L $node && -r $node && -w $node ]] || fail "No read/write access to $node."
done
[[ $(stat -c '%Hr:%Lr' "$rpc") == "$(< /sys/class/misc/fastrpc-cdsp/dev)" ]] ||
    fail "FastRPC device mismatch."
shell=/usr/lib/dsp/cdsp/fastrpc_shell_unsigned_3
[[ -f $shell && -r $shell && -s $shell ]] || fail "Matching CDSP shell required at $shell."
echo "CDSP and user access checks passed. Firmware pairing and inference remain unverified."
