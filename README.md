<table>
<tr>
<td width="65%" valign="top">
<h1>Uke Linux</h1>
<p><strong>Fedora Rawhide for POCO Pad X1 and Xiaomi Pad 7</strong></p>
<p>Uke Linux brings KDE Plasma on Wayland to Snapdragon 7+ Gen 3 tablets (SM7675). It runs standard Fedora userspace on a kernel adapted for Uke.</p>
<p><strong>Experimental alpha</strong> · AArch64 · <code>uke</code> · Updated 13 December 2026</p>
</td>
<td width="35%" valign="top" align="center">
<br>
<img src="assets/images/uke-fedora-mockup.png" width="240" alt="Xiaomi Pad 7 mockup with Fedora KDE Plasma">
</td>
</tr>
<tr>
<td colspan="2" align="center">
<img src="assets/screenshots/KDE-Plasma/Fedora_Rawhide_X1_UKE_KDE_Plasma_Fastfetch_731.png" width="100%" alt="Fedora Rawhide with KDE Plasma on the POCO Pad X1, 17 October 2026">
</td>
</tr>
</table>

[Downloads](#downloads) · [Hardware support](#hardware-support) · [Build from source](#build-from-source) · [Documentation](#documentation) · [Screenshots](assets/screenshots/README.md) · [Changelog](CHANGELOG.md) · [Contribute](CONTRIBUTING.md)

## Downloads

> [!NOTE]
> **Coming soon.** Fedora Rawhide images for Uke are in development.
> Download links, checksums and installation instructions will appear here at release.

> [!WARNING]
> Fastboot singleboot installation replaces `userdata` and `super`. This erases Android and user data.
> Back up your files, save matching stock firmware and prepare a recovery plan before installing.
> Installation requires an unlocked bootloader. Charging and thermal protection still need further testing.

## Project status

**Reference device** · POCO Pad X1 · 8 GB RAM · 512 GB storage

Linux `7.3.8-35-senemos` is the latest kernel verified on this tablet.
It boots through the stock Android bootloader and passes A/B slot health checks.

| Feature | Verified on POCO Pad X1 |
| --- | --- |
| **Cameras** | Both cameras capture full-resolution photos, stream 1080p30 video through PipeWire and record H.264. Tap-to-focus works on the rear camera. |
| **Desktop** | KDE Plasma runs at 3200 × 2136 up to 144 Hz, with multitouch, automatic rotation, adaptive brightness and an on-screen keyboard. |
| **Graphics and video** | Freedreno provides OpenGL ES acceleration, Turnip supports Vulkan and Qualcomm Iris handles video decoding and encoding. |
| **External displays** | USB-C DisplayPort reached 4K at 60 Hz on a Samsung M70F. A Juo JH925 dock provided HDMI video and audio, Ethernet and USB connectivity. |
| **Audio and wireless** | Four speakers and built-in microphones support playback and recording. Wi-Fi reconnects automatically. Bluetooth supports LDAC stereo playback. |
| **Updates** | Signed kernel updates use the inactive boot slot and preserve the last working slot for rollback. |

### Xiaomi Pad 7 compatibility

A [community tester](https://github.com/MCC45TR/uke-linux/issues/18) reached
KDE setup with an AVB footer and stock DTBO. Compatibility can vary by firmware,
panel and storage configuration. Before testing, review reports on
[boot](https://github.com/MCC45TR/uke-linux/issues/14),
[emergency input](https://github.com/MCC45TR/uke-linux/issues/19) and
[UFS writes](https://github.com/MCC45TR/uke-linux/issues/20).
Full hardware support on Xiaomi Pad 7 remains unverified.

## Hardware support

Results below cover **POCO Pad X1** tests through **13 December 2026** across
several Fedora Rawhide AArch64 builds. Each row describes a specific configuration.
Kernel and package versions vary between tests.

🟢 Working · 🟡 Partial · 🔴 Unavailable · ⚪ Unverified · ⏸️ Disabled

<details open>
<summary><strong>Cameras and recording</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Front camera | 🟢 Working | Fixed focus with a choice of centered crop or wide view. JPEG capture reached 3272 × 2460. |
| Rear camera | 🟢 Working | JPEG capture reached 4200 × 3120. Tap-to-focus worked on a selected subject but can fail in scenes with little detail. |
| Live video | 🟢 Working | PipeWire lists both cameras by location. Each delivered 180 frames at 1080p30 in separate tests. Simultaneous previews also worked. |
| H.264 recording | 🟢 Working | Iris encoded video directly from each camera’s buffers without copying raw frames. |
| Camera controls | 🟢 Working | Tests covered exposure, sensor gain, contrast, saturation and 50/60 Hz anti-flicker settings. Two brightness levels are available for the rear torch. |
| Document scanning | 🟢 Working | Uke Plasma Camera saved a two-page PDF with perspective correction. QR and barcode scanning run locally. |
| Dual-camera recording | 🟡 Partial | Picture-in-picture produced a 720p H.264 clip. Audio and recording duration still need work in this mode. |
| Stabilization and color | 🟡 Partial | Both sensors supply factory white balance data. Stabilization in calls and color accuracy across lighting conditions need more testing. |

[Uke Plasma Camera features and controls](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main/components/uke-plasma-camera)

</details>

<details>
<summary><strong>Display, graphics and video acceleration</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Internal display | 🟢 Working | Native resolution is 3200 × 2136 with DSC on the O82 panel. Other modes include 2400 × 1602, 2000 × 1335 and 1200 × 801. |
| Refresh rate and VRR | 🟢 Working | Fixed refresh rates passed at 30, 48, 50, 60, 90, 120 and 144 Hz. Adaptive sync worked across 30–144 Hz. |
| Brightness and screen power | 🟢 Working | Plasma and Uke Control support brightness adjustment. Screen wake works after blanking. Uke Control also reduces blanking during resolution changes. |
| HDR and color | 🟡 Partial | A development profile enabled HDR10 direct scanout at 60 and 144 Hz. Tests also covered 10-bit output, Display P3 and SDR hardware 3D LUTs. Optical accuracy remains unverified. |
| Plasma and Wayland | 🟢 Working | Desktop acceleration, hardware cursor and direct NV12 video presentation on two displays work in compatible modes. Some layouts require GPU composition. |
| Adreno 732 and OpenGL ES | 🟢 Working | Freedreno accelerates OpenGL ES rendering. Display tests included importing compressed Qualcomm buffers. |
| Vulkan | 🟢 Working | Turnip ran graphics, transfer and compute workloads. Full conformance and variable-rate shading performance remain unverified. |
| OpenCL | 🟡 Partial | Darktable initialized OpenCL through Rusticl on Adreno 732 with Mesa 26.3.1-5. Broader application testing is pending. |
| Hardware video | 🟢 Working | Iris decoded H.264, HEVC and VP9 and encoded H.264 and HEVC. Tests included HEVC Main 10, direct 10-bit transcoding and short UHD encoding runs. Hardware AV1 is disabled on this device. |
| VA-API | 🟢 Working | Core Meta 1.4.2 accepts I420 and NV12 uploads. Both formats encoded and decoded all 24 frames in short H.264 tests. |
| Browser video | 🟡 Partial | Chrome uses accelerated compositing and hardware decoding. Frame drops vary during 4K60 playback. Browser encoding, HDR and WebGPU need further testing. |

</details>

<details>
<summary><strong>Touch, keyboards and sensors</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Touchscreen | 🟢 Working | NT36532 firmware supports single-touch and multitouch input. Wet-touch behavior needs further testing. |
| On-screen keyboard | 🟢 Working | Uke Keyboard supports desktop, floating and static layouts. Typing, key repeat and Plasma search were tested in isolated Wayland sessions. |
| Stylus | 🟡 Partial | Basic pen input works. Pressure, tilt and Focus Pen behavior still need physical verification. |
| Power and volume buttons | 🟢 Working | Normal input works. Wake from deep sleep remains unverified. |
| USB mouse and keyboard | 🟡 Partial | A docked USB mouse worked. Linux also detected a USB keyboard. Early-boot keyboard input still needs a physical test. |
| Pogo keyboard | 🟡 Partial | Authentication and desktop integration are packaged. Physical typing, touchpad and wake behavior remain unverified. |
| Screen rotation | 🟢 Working | Automatic and manual rotation preserve touch alignment in all four orientations. |
| Light and proximity | 🟢 Working | Front and rear light sensors drive automatic brightness. Front proximity readings distinguish near and far states. |
| Motion and compass | 🟡 Partial | IIO supplies gyroscope, gravity, linear acceleration and rotation samples. Compass accuracy and calibration need further testing. |
| Magnetic cover | 🟢 Working | Cover events and closed-cover display layouts were tested. Automatic switching between dock layouts needs more physical testing. |
| Ambient color and flicker | 🟢 Working | Ambient color readings drove display white balance. Flicker waveforms were captured alongside rear-camera video. Absolute calibration remains open. |
| SAR and body proximity | ⏸️ Disabled | No usable sensor response was observed. |

[Uke Keyboard](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main/components/uke-keyboard) · [Uke Control](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main/components/uke-control-qt)

</details>

<details>
<summary><strong>Wireless, USB and external displays</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Wi-Fi | 🟢 Working | Automatic connection, SSH and file transfers work. Operation at 6 GHz and Wake-on-WLAN remain unverified. |
| Bluetooth | 🟢 Working | Mouse pairing, reconnection, LDAC stereo playback and saved adapter settings across reboot were tested. Headset microphone modes remain unverified. |
| KDE Connect | 🟡 Partial | Discovery works. Pairing and file transfers need testing. |
| USB-C roles and power | 🟡 Partial | USB-C supports device mode, powered docks and role changes. Disconnecting a 4K display restored device mode. Power changes during sleep remain untested. |
| USB hubs and SuperSpeed | 🟡 Partial | A Juo JH925 dock detected USB 2 and USB 3 devices. Its hub and Ethernet adapter enumerated at 5 Gbit/s. Sustained storage throughput remains unverified. |
| USB serial and networking | 🟢 Working | Optional CDC ACM console and ECM networking with SSH were tested. Both are off by default. |
| USB Ethernet | 🟢 Working | An RTL8153 adapter in the dock negotiated a 1 Gbit/s link. Sustained throughput and packet loss need further testing. |
| USB-C DisplayPort | 🟢 Working | A Samsung M70F ran at 3840 × 2160 at 60 Hz over two HBR3 lanes with DSC alongside the internal 144 Hz panel. Timing selection matters on some monitors. |
| HDMI through a dock | 🟢 Working | HDMI output through a Juo JH925 reached 1440p at 60 Hz with 10-bit color and 75 Hz with 8-bit color. HDMI-CEC remains unverified. |
| External HDR | 🟡 Partial | Tests covered 1440p60 HDR and 4K30 HDR with the internal panel at 144 Hz. Simultaneous 4K60 HDR and native internal 144 Hz exceeded the tested DSC allocation. |
| Multiple displays | 🟡 Partial | With the cover closed, a single dock drove 1080p60 and 1440p75 displays together. A direct ViewSonic connection negotiated four HBR2 lanes. Four-lane HBR3 remains unverified. |
| Monitor brightness | 🟢 Working | DDC/CI brightness control works on a ViewSonic VA3209-2K-MHD. Adapter support varies. |
| NFC tag interface | 🟡 Partial | NFC tag hardware responds over I²C. Wireless transfer and NFC reader functionality remain unverified. |
| Infrared transmitter | ⚪ Unverified | Linux registers the transmitter. Optical output and receiver response still need testing. |

</details>

<details>
<summary><strong>Speakers, microphones and audio routing</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Internal speakers | 🟢 Working | All four channels work at gain 223. Higher gain remains blocked pending protection tests. |
| Microphones | 🟢 Working | Built-in microphone recording and four-channel capture passed device tests. |
| Simultaneous audio | 🟢 Working | PipeWire handled speaker playback, DisplayPort audio and built-in microphone capture simultaneously. |
| Bluetooth and HDMI | 🟢 Working | Stereo playback worked with Space Q45 headphones and a monitor connected through a Juo JH925 dock. |
| USB audio | 🟢 Working | Playback and recording were verified with USB audio hardware. |

</details>

<details>
<summary><strong>Boot, updates, CPU and storage</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Fedora boot | 🟢 Working | Linux `7.3.8-35-unstable` boots through the stock Android bootloader into KDE Plasma. |
| A/B updates | 🟢 Working | Signed updates stage the inactive slot. A controlled boot failure triggered rollback to the previously accepted slot. |
| Reboot and shutdown | 🟢 Working | Normal reboot, shutdown and Fastboot entry were tested. Power-off charging is tracked separately below. |
| Recovery | 🟡 Partial | Fedora Live Rescue booted with a read-only, dm-verity-verified root. Recovery entry, authentication and repair still need wider testing. |
| CPU and power profiles | 🟢 Working | All eight cores and three frequency policies are active. Tested cluster peaks were about 1.90, 2.61 and 2.80 GHz. Power Saver caps the GPU at 633 MHz. |
| Memory | 🟢 Working | Linux reports about 7.2 GiB of usable RAM on the 8 GB model. Long-duration stress testing remains open. |
| UFS and ext4 | 🟢 Working | Kioxia UFS storage passed read/write integrity, WriteBooster, Hibern8 and dynamic gear tests. Under load, it reached HS-G4 Rate B ×2. |
| UFS queues and encryption | 🟡 Partial | Nine hardware queues are exposed. Wrapped-key I/O passed on a dedicated test mapping. Encrypted root and secure automatic key release remain unverified. |
| Bandwidth monitoring | 🟡 Partial | CPU and DDR monitoring and eight cache counters respond. Calibration and power savings need measurement. |
| UEFI, EL2 and KVM | 🟡 Partial | An experimental U-Boot setup launched Fedora at EL1. UEFI, physical EL2 entry and KVM remain unverified on the reference installation. |

</details>

<details>
<summary><strong>Battery, charging, sleep and platform services</strong></summary>

| Feature | Status | Tested behavior and limits |
| --- | --- | --- |
| Battery monitoring | 🟢 Working | Plasma reports battery status. Uke Control shows charge history, voltage, current, temperature, health and charge-pump telemetry. |
| USB charging and PD | 🟡 Partial | Charging works over a direct USB connection and through a powered dock. Sustained 45 W charging and support for all PD contracts remain unverified. |
| Charge limits | 🟡 Partial | Firmware thresholds are adjustable. Charging stopped near the selected upper limit. Restart behavior needs more testing. |
| Charging and thermal protection | 🟡 Partial | Temperature reporting, CPU and GPU limits and protection service startup were tested. Physical cutoff, moisture detection and fault response still need validation. |
| Battery bypass | ⚪ Unverified | Low battery current on dock power does not establish battery isolation. |
| Power-off charging | ⚪ Unverified | Charging-only mode booted in a virtual machine. Mode entry, screen timeout and button behavior still need testing on hardware. |
| Suspend-to-idle | 🟡 Partial | RTC wake, sensor recovery and restoration of the previous display state passed short tests. Repeated cycles, Wi-Fi, dock recovery and sleep power use need more testing. |
| Deep sleep and wake | ⚪ Unverified | Reliable wake from the power button, keyboard or USB cable remains unverified. |
| Hibernation | 🔴 Unavailable | Swap and zswap work. A protected resume path is still in development. |
| Notification LED and flashlight | 🟢 Working | Uke Control adjusts RGB color and brightness. Flashlight settings include off, 50% and 100%. |
| Clock | 🟡 Partial | Saved time is restored before network synchronization. RTC alarms can wake the tablet. Independent wall-clock retention remains unverified. |
| Platform services | 🟡 Partial | ADSP, WPSS and PMIC GLINK services run. CDSP compute and broader restart recovery need more testing. |
| Hexagon NPU | 🟡 Experimental | [HTP0 launcher and checks](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main/components/uke-control/tools/npu) for llama.cpp. Model inference on the POCO Pad X1 remains unverified. |
| CoreSight tracing | ⏸️ Disabled | Tracing remains disabled following earlier resets. |

</details>

## Distribution branches

| Distribution | Branch | Scope |
| --- | --- | --- |
| Fedora Rawhide | [Fedora](https://github.com/MCC45TR/uke-linux/tree/Fedora) | Default branch for desktop images and device integration. |
| Ubuntu | [Ubuntu](https://github.com/MCC45TR/uke-linux/tree/Ubuntu) | ARM64 packaging and test root filesystems. |
| Arch Linux | [Arch-Linux](https://github.com/MCC45TR/uke-linux/tree/Arch-Linux) | Early development. No validated installation image yet. |

Each branch pins its own components. Boot, recovery, updates and hardware
support require separate testing on each distribution. See the
[distribution roadmap](DISTRIBUTIONS.md) for details.

## Build from source

Clone the Fedora branch with its pinned components, then preview build settings.

```sh
git clone --branch Fedora --recurse-submodules https://github.com/MCC45TR/uke-linux.git
cd uke-linux
./ukelinux.sh --dry-run
```

Run `./ukelinux.sh` to choose a desktop, filesystem, boot layout and package
channel. Build artifacts go to `out/`.

See the [public build guide](https://github.com/MCC45TR/uke-fedora-builder/blob/main/docs/PUBLIC-BUILD.md)
for host requirements, source verification and build options.

<details>
<summary><strong>Existing checkouts, kernel builds and GitHub Actions</strong></summary>

**Update an existing checkout and sync pinned components**

```sh
git pull --ff-only --recurse-submodules
git submodule update --init --recursive
```

**Build only the kernel**

```sh
./ukelinux.sh --build kernel
```

**GitHub Actions**

- [Standard images](.github/workflows/desktop-images.yml) cover KDE Plasma and GNOME for singleboot and multiboot.
- [Custom images](.github/workflows/custom-image.yml) let you build individual configurations.

Treat these artifacts as development builds until installation and recovery
have been verified for your device.

</details>

### Updating an existing Fedora installation

Update Fedora from your configured signed repositories.

```sh
sudo dnf update --refresh
```

Use matching kernel, module, device tree and boot profile versions. On a standard
installation, wait for staging to finish before rebooting. After reboot, run
`uname -r` to verify which kernel is running.

**A/B rollback restores only the boot slot.** It cannot recover shared root
filesystem contents or personal files. Automatic staging with an AVB footer
and RAM-only Fastboot rescue depend on firmware and still need validation.
Review [boot profiles and recovery instructions](https://github.com/MCC45TR/uke-fedora-builder/blob/main/docs/PUBLIC-BUILD.md#output-and-manual-installation)
for your installation.

## Documentation

| Topic | Resources |
| --- | --- |
| Getting started | [Build guide](https://github.com/MCC45TR/uke-fedora-builder/blob/main/docs/PUBLIC-BUILD.md) · [Image profiles](https://github.com/MCC45TR/uke-fedora-builder/blob/main/docs/guides/desktop-image-profiles.md) · [Manual installation](https://github.com/MCC45TR/uke-fedora-builder/blob/main/docs/PUBLIC-BUILD.md#output-and-manual-installation) |
| Project updates | [Changelog](CHANGELOG.md) · [Distribution roadmap](DISTRIBUTIONS.md) · [Desktop gallery](assets/screenshots/README.md) |
| Development | [Kernel layout](https://github.com/MCC45TR/senemos-uke-kernel-mainline/blob/7.3.x/docs/README.md) · [Hardware Support](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main) |
| Contributing | [Contribution guide](CONTRIBUTING.md) · [Report a bug](https://github.com/MCC45TR/uke-linux/issues/new?template=bug_report.yml) · [Security policy](SECURITY.md) |

When reporting a hardware issue, include your tablet model, memory and storage
configuration, kernel version, desktop and steps to reproduce it. Remove
serial numbers, credentials and personal data from logs and screenshots.

### Project repositories

| Component | Repository |
| --- | --- |
| Kernel and device trees | [senemos-uke-kernel-mainline](https://github.com/MCC45TR/senemos-uke-kernel-mainline/tree/7.3.x) |
| Drivers, applications and packaging | [uke-linux-hardware-support](https://github.com/MCC45TR/uke-linux-hardware-support/tree/main) |
| Image builder | [uke-fedora-builder](https://github.com/MCC45TR/uke-fedora-builder/tree/main) |
| Image distribution | [uke-linux-images](https://github.com/MCC45TR/uke-linux-images/tree/main) |
| Desktop packaging | [uke-desktop-environment-support](https://github.com/MCC45TR/uke-desktop-environment-support/tree/main) |
| OrangeFox Recovery | [orangefox_device_xiaomi_uke](https://github.com/MCC45TR/orangefox_device_xiaomi_uke/tree/R12.0) |
| Experimental UEFI | [uke-project-aloha](https://github.com/MCC45TR/uke-project-aloha/tree/main) |

Repository links track active development branches. To reproduce a specific
workspace, use the component commits pinned by your distribution branch.

## Contributors

Thanks to [RealDexxo](https://github.com/RealDexxo) for speaker support and
improvements to the build scripts.

Special thanks to [Shantil-K](https://github.com/Shantil-K) for major contributions
to camera bring-up and image quality, offline charging, Wi-Fi Direct, display wake times,
speaker protection, UFS storage support and many other kernel and hardware improvements.

See [contributor profiles and Xiaomi Pad 7 compatibility notes](AUTHORS.md).

## License

Original project files use the [MIT License](LICENSE). Components retain their
own licenses and attribution.

Uke Linux is an independent community project unaffiliated with Fedora, Xiaomi,
POCO or Qualcomm.
