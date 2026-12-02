Tested device: Xiaomi Pad 7 (SM7675, board name "uke"; the configured sound card
name is `POCO-Pad-X1`), Fedora Rawhide AArch64, Linux 7.3.0, native boot image
release 20, `speakers` audio profile.

**Result: all four internal speakers play on the Xiaomi Pad 7.** All four
amplifiers probe, their PLLs lock, the DSP consumes a four-channel S16_LE stream
at 48 kHz, each speaker was played individually, and desktop playback works
through ALSA UCM and PipeWire. Not tested: HDMI audio on this card revision,
sample widths above 16 bit, speaker calibration, microphones, suspend, thermal
behavior at high volume.

Xiaomi Pad 7, Fedora Rawhide KDE, 7.3.6-53 with the camera layers (unofficial
COPR test build, image only), RAM boot and then boot_a, 2 December 2026:

| | Before | After |
|---|---|---|
| Plasma Camera 26.11.90, landscape | both pictures turned by 90 degrees | both upright, no application setting |
| Capture | 20 of 20 frames each | 20 of 20 frames each |
