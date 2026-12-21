# Uke Linux contributors

[Uke Linux](README.md) brings together work across several repositories.
See the commit history for [this workspace](https://github.com/MCC45TR/uke-linux/graphs/contributors),
[Senemos](https://github.com/MCC45TR/senemos-uke-kernel-mainline/graphs/contributors)
and [Hardware Support](https://github.com/MCC45TR/uke-linux-hardware-support/graphs/contributors).

## [RealDexxo](https://github.com/RealDexxo)

RealDexxo contributed the internal speaker path for the Xiaomi Pad 7 and
improved the kernel build scripts.

### Xiaomi Pad 7 speaker support

Excerpt from [RealDexxo’s speaker report, 26 October 2026](https://github.com/MCC45TR/senemos-uke-kernel-mainline/blob/089368c535b4981e3738ba82b373069da5ddf28d/docs/INTERNAL-SPEAKERS-20261026.md).

Tested device: Xiaomi Pad 7 (SM7675, board name "uke"; the configured sound card
name is `POCO-Pad-X1`), Fedora Rawhide AArch64, Linux 7.3.0, native boot image
release 20, `speakers` audio profile.

**Result: all four internal speakers play on the Xiaomi Pad 7.** All four
amplifiers probe, their PLLs lock, the DSP consumes a four-channel S16_LE stream
at 48 kHz, each speaker was played individually, and desktop playback works
through ALSA UCM and PipeWire. Not tested: HDMI audio on this card revision,
sample widths above 16 bit, speaker calibration, microphones, suspend, thermal
behavior at high volume.

## [Shantil-K](https://github.com/Shantil-K)

Shantil-K contributed camera initialization and image quality fixes, offline
charging estimates, Wi-Fi Direct, faster display wake, speaker protection,
UFS storage support and hardware video improvements.

### Xiaomi Pad 7 camera orientation

Excerpt from [Shantil-K’s camera rotation notes, 2 December 2026](https://github.com/MCC45TR/senemos-uke-kernel-mainline/blob/c64fc18881e98876b682a7085a0613b4eda78caf/kernel/patches/media/uke-camera-rotation-736/README.md).

Xiaomi Pad 7, Fedora Rawhide KDE, 7.3.6-53 with the camera layers (unofficial
COPR test build, image only), RAM boot and then boot_a, 2 December 2026:

| | Before | After |
|---|---|---|
| Plasma Camera 26.11.90, landscape | both pictures turned by 90 degrees | both upright, no application setting |
| Capture | 20 of 20 frames each | 20 of 20 frames each |

These excerpts describe specific Xiaomi Pad 7 builds. See [hardware support](README.md#hardware-support)
for current POCO Pad X1 results.

## [saksham-991](https://github.com/saksham-991)

saksham-991 contributed the [Hexagon HTP launcher and FastRPC search path](https://github.com/MCC45TR/uke-linux/pull/26)
for the Xiaomi Pad 7, including the v73 flash attention settings.

The [pogo keyboard report](https://github.com/MCC45TR/uke-linux/pull/25)
from saksham-991 informed Uke Control's handling of replacement MiAuth
challenges. Uke uses its own authentication service and firmware checks.
