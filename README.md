<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
<div align="center">

# Hackintosh Radeon 610M — macOS Metal Driver

**AMD Mendocino · macOS Sequoia & Tahoe · Ryzen 7520U/7320U**

[![macOS Sequoia 15.8.1 and 15.8.5](https://img.shields.io/badge/macOS-Sequoia%2015.8.1%20%C2%B7%2015.8.5-000000?style=flat-square&logo=apple&logoColor=white)](https://github.com/RLuf/hackintosh-radeon-610m)
[![macOS Tahoe 26.7.5 — official stable release](https://img.shields.io/badge/macOS-Tahoe%2026.7.5%20%C2%B7%20Stable-2ea043?style=flat-square&logo=apple&logoColor=white)](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065)
[![GPU AMD Radeon 610M](https://img.shields.io/badge/GPU-AMD%20Radeon%20610M%20(1002%3A1506)-ED1C24?style=flat-square&logo=amd&logoColor=white)](https://github.com/RLuf/hackintosh-radeon-610m)
[![Architecture RDNA 2 GC 10.3.7](https://img.shields.io/badge/Arch-RDNA%202%20%C2%B7%20GC%2010.3.7%20%C2%B7%202%20CUs-ED1C24?style=flat-square)](https://github.com/RLuf/hackintosh-radeon-610m)
[![Acceleration Metal 3D + WindowServer](https://img.shields.io/badge/Accel-Metal%203D%20%2B%20WindowServer-2ea043?style=flat-square)](https://github.com/RLuf/hackintosh-radeon-610m)
[![License GPL-2.0](https://img.shields.io/badge/License-GPL--2.0-0969da?style=flat-square)](LICENSE)
[![DOI 10.5281/zenodo.25740290](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25740290-0969da?style=flat-square)](https://doi.org/10.5281/zenodo.25740290)

**Homologated by Roger Luft, author of the Radeon 610M port, on the Lenovo IdeaPad 1 82X5: macOS Sequoia 15.8.1 (24H32) and 15.8.5 (24H350), and macOS Tahoe 26.7.5 (25G450).**

**Official project release: macOS Tahoe 26 is now stable from [`v0065`](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065), with Metal, sound and panel brightness. [How to set it up](docs/INSTALL.md#macos-tahoe-26).**

**[Install](#installation) · [Download](https://github.com/RLuf/hackintosh-radeon-610m/releases/latest) · [Tests](#tests) · [Videos](#videos) · [Troubleshooting](#hackintosh-troubleshooting)**

**English** · [Português (Brasil)](README.pt-BR.md)

</div>

---

## Does the Radeon 610M work on macOS?

**Yes, since November 26, 2026.** This Hackintosh driver gives the **AMD Radeon 610M** graphics acceleration with Metal on **macOS Sequoia** and, from `v0065`, on **macOS Tahoe 26**, on laptops with the **Ryzen 5 7520U** and, from `v0043`, the **Ryzen 3 7320U**. To install it, see [Installation](#installation), right below.

### Supported macOS versions

| macOS | Verified version(s) and build(s) | Project release | Status |
|---|---|---|---|
| **Sequoia 15** | 15.8.1 (24H32), 15.8.3 (24H241), 15.8.4 (24H326), 15.8.5 (24H350) | [v0065](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065) | ✅ Stable |
| **Tahoe 26** | **26.7.5 (25G450)** | **[v0065](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0065)** | ✅ Official stable support on the reference machine |

Laptops it has run on:

| Laptop | Processor | macOS | Source |
|---|---|---|---|
| **Lenovo IdeaPad 1 82X5** | Ryzen 5 7520U | Sequoia 15.8.1 and 15.8.5, Tahoe 26.7.5 | Reference machine of the port |
| **HP 14-em0021la** | Ryzen 5 7520U | Sequoia 15.8.3 | [Issue #1](https://github.com/RLuf/hackintosh-radeon-610m/issues/1) |
| **Acer Aspire 3 A315-24P** | Ryzen 5 7520U | Sequoia | [Issue #27](https://github.com/RLuf/hackintosh-radeon-610m/issues/27) |
| **Asus Vivobook Go 14 E1404FA** | Ryzen 3 7320U | Sequoia 15.8.3 | [Issue #3](https://github.com/RLuf/hackintosh-radeon-610m/issues/3) |
| **HP 15 (8DC9)** | Ryzen 3 7320U | Sequoia 15.8.4 | [Issue #6](https://github.com/RLuf/hackintosh-radeon-610m/issues/6) |

---

## Installation

One installer does the work: it detects the GPU, builds the video BIOS, copies the kext, edits `config.plist` and keeps a backup of the EFI. The commands are the same on every laptop in the table above. Start from the row that describes your computer:

| Your computer now | What to do |
|---|---|
| **No macOS yet** (only Linux or Windows) | Start with [**fzmacinstall**](https://github.com/RLuf/fzmacinstall): from Linux, it prepares a disk with Apple's recovery and an OpenCore EFI generated for your hardware. With macOS installed, come back here for the graphics driver. While still on Linux, save this computer's video BIOS table to a USB stick, because the driver installer needs it when macOS does not publish it: `sudo cat /sys/firmware/acpi/tables/VFCT > VFCT.bin` |
| **macOS Sequoia or Tahoe already boots through OpenCore** | Install the driver with the three steps below. |
| **An older version of this driver is installed** | Download the latest release and follow the same three steps. |

### Install the driver in three steps

1. Download `Radeon610M-<version>.zip` from the [latest release](https://github.com/RLuf/hackintosh-radeon-610m/releases/latest) and unzip it. Keep a USB stick that boots macOS without this driver.
2. In Terminal, go to the `installer` folder inside it and run the check, which writes nothing, and then the installation:

   ```bash
   cd installer
   bash install-610m.sh            # check only, writes nothing
   bash install-610m.sh --apply    # install (with backup)
   ```

3. Restart and log in. About a minute later, a report opens on the screen saying whether the driver came up.

To go back to the EFI from before the driver: `bash install-610m.sh --undo`. On the Ryzen 5 7520U, `bash install-610m.sh --power --apply` also installs the CPU power module. `bash install-610m.sh --brightness --apply` also installs the brightness control of the internal panel. On macOS Tahoe the installer adds the boot-arg macOS 26 needs by itself; sound and the rest of the Tahoe setup are in [macOS Tahoe 26](docs/INSTALL.md#macos-tahoe-26).

Every step explained, with the requirements and the common problems: **[step-by-step guide](docs/INSTALL.md)**. The driver was developed on 15.8.1 (24H32); on the same Lenovo 82X5 it runs Metal and the GPU-composited desktop on 15.8.5 (24H350), and it has run on 15.8.3 (24H241) and 15.8.4 (24H326).

**Which files go where?** The whole OpenCore EFI folder of the reference machine, file by file, with what each one is for: **[EFI folder structure](docs/tree.md)**.

From `v0044` the package also carries `MendocinoPowerManagement.kext` (CPU idle C1/C2 for the Ryzen 5 7520U, by HarveyYasuo, GPL-2.0), installed only with `--power`.

From `v0052` to `v0060` the release number is the number of the last patch in the series; `v0061` to `v0063` are documentation releases with the same 60 patches and the same driver as `v0060`, `v0064` adds patch `0061` and `v0065` adds patches `0062` and `0063`. Five features are optional and off by default, each turned on by one boot-arg: `-rmbvcn` (`v0053`, H.264 and HEVC hardware video; from `v0058` the codecs are published with no other step), `-rmbvblsync` (`v0054`, display tick on the panel's vertical blank, measured at 60.00 ticks per second on the reference machine), `-rmbsensors` (`v0056`, die temperature and GPU clocks in the I/O Registry), `-rmbdither` (`v0064`, smooth gradients on 6-bit panels) and `-rmbgopbl` (`v0065`, brightness control of the internal panel, with `SSDT-PNLF-FZ.aml`). See [Optional features](docs/INSTALL.md#optional-features).

---

## Tests

After the restart, check the graphics with **Hackintosh Video Tools**, the test program in [`tests/`](tests/): 20 automatic tests of Metal, display, OpenGL, OpenCL and H.264/HEVC hardware video, plus stress loads and live charts of memory, load, temperature and power. It changes nothing on the system.

1. [Download the `.dmg`](https://github.com/RLuf/hackintosh-radeon-610m/raw/main/tests/HackintoshVideoTools-0.1.3.dmg), open it and drag the app onto Applications.
2. The first time, allow it in System Settings > Privacy & Security > "Open Anyway".
3. Press "Run all tests". "Save report" writes a report you can attach to an [issue](https://github.com/RLuf/hackintosh-radeon-610m/issues).

On the Lenovo 82X5, 20 of 20 tests pass with `-rmbvcn` and `-rmbsensors`. What each test does: **[tests/README.md](tests/README.md)**.

---

## Overview

On **November 26, 2026**, full **Metal 3D rendering** and **GPU-composited WindowServer display** ran bare-metal for the first time on the **AMD Radeon 610M (`1002:1506`)** inside a **Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U)** running **macOS Sequoia 15.8.1**.

Out of the box, macOS ships zero support for AMD Mendocino (`GC 10.3.7`): `ioreg -c IOAccelerator` comes up empty, no Apple kext matches `0x1506`, and existing community AMD APU efforts — such as NootedRed (Vega) and Radeonized for the 680M ([`src/common/rb_gpuname.h:57`](https://github.com/FranciumOS-org/Radeonized/blob/a5399fe1f3f0338dce3996c6638e78822c5d942c/src/common/rb_gpuname.h#L57-L58)) — do not support the 610M.

This project applies a **63-patch series** on top of **RembrandtGfx** (a [Lilu](https://github.com/acidanthera/Lilu) kernel plugin) to adapt Apple's **Navi 23** graphics stack (`AMDRadeonX6000`, `AMDRadeonX6000Framebuffer`, `AMDRadeonX6000HWLibs`, and the user-space Metal driver) at runtime to Mendocino's much smaller silicon — discovered boot by boot by cross-checking live hardware measurements against Linux `amdgpu`, Mesa, and Apple binary disassembly.

### Measured Highlights

| Metric | Measured Result |
|---|---|
| **3D & Compute** | **`324.2 GFLOPS`** (`metal-bench` FP32 compute shader), animated 3D *Sequoia* & *Macintosh* wallpapers, OpenGL 3D |
| **GPU Clocks** | **`400–533 MHz`** idle → **`1900 MHz`** peak boost under load (`GFXCLK` via SMU `13.0.8`) |
| **Compositor Efficiency** | `WindowServer` CPU dropped from **~49%** (software rendering) to **~3%** (Metal hardware composition), **`0`** GPU errors, **`0`** kernel panics |
| **Interrupt Latency** | **`~1.8 ms`** Metal command round-trip (`IH` ring / `MSI`) |

### Videos

The YouTube videos come out one per day at 17:00 UTC (14:00 in Brasília), from December 30, 2026 to January 8, 2027; each link opens on the date next to it. The files in this repository play right away.

| Video | English | Brazilian Portuguese |
|---|---|---|
| The Radeon 610M running macOS Sequoia with Metal | [English](video/radeon610m-short-en.mp4) (0:27) · [YouTube](https://youtu.be/EOn1XQW1IRE) (Dec 30) | [Portuguese](video/radeon610m-short-pt.mp4) (0:33) · [YouTube](https://youtu.be/Hb7uQPYvV4E) (Jan 4) |
| Hackintosh Video Tools: 20 real acceleration tests, 20 of 20 | [English](video/radeon610m-video-tools-en.mp4) (0:57) · [YouTube](https://youtu.be/a0pvUhB5Ehg) (Dec 31) | [Portuguese](video/radeon610m-video-tools-pt.mp4) (1:08) · [YouTube](https://youtu.be/5_0WXcPeTbA) (Jan 5) |
| The frame clock, from 61.75 to 60.00 | [English](video/radeon610m-frameclock-en.mp4) (0:25) · [YouTube](https://youtu.be/8wR76L7j8Bs) (Jan 1) | [Portuguese](video/radeon610m-frameclock-pt.mp4) (0:26) · [YouTube](https://youtu.be/2Z6n2aF-hHA) (Jan 6) |
| SuperTuxKart through Metal, with live GPU readings | [English](video/radeon610m-game-metal-en.mp4) (0:50) · [YouTube](https://youtu.be/YG0GO4m4ThA) (Jan 2) | [Portuguese](video/radeon610m-game-metal-pt.mp4) (0:59) · [YouTube](https://youtu.be/92-OYA539lI) (Jan 7) |
| Five things that stop the installation, and what fixed each one | [English](video/radeon610m-install-troubleshooting-en.mp4) (1:34) · [YouTube](https://youtu.be/sQi3ojADHBY) (Jan 3) | [Portuguese](video/radeon610m-install-troubleshooting-pt.mp4) (1:43) · [YouTube](https://youtu.be/AcYzOSucDp0) (Jan 8) |

---

## Hackintosh Troubleshooting

Problems seen while installing and running macOS on the reference machine, and what to do:

| Symptom | What to do |
|---|---|
| **`PKDownloadError error 8`** during the macOS installer countdown | Start the installation again and do not touch the mouse, trackpad or keyboard until it restarts. The time shown is very imprecise. [Details](docs/TROUBLESHOOTING.md#pkdownloaderror-error-8-while-installing-macos) |
| **macOS installer freezes** after the first 5 to 10 lines of its first boot | Wait: the boot continues by itself. Possible cause: the search for USB devices. [Details](docs/TROUBLESHOOTING.md#macos-installer-freezes-after-the-first-lines-of-the-first-boot) |
| **Apple Account screen** in the setup after the installation | Skip it, without signing in or creating an account: **Set Up Later**, then **Skip**. [Details](docs/TROUBLESHOOTING.md#skip-the-apple-account-during-the-macos-setup) |
| **White desktop background** after the installation finishes | The animated wallpaper needs graphics acceleration: install the [Radeon 610M driver](docs/INSTALL.md). [Details](docs/TROUBLESHOOTING.md#white-desktop-background-after-installing-macos-sequoia) |
| **`VFCT table: NOT published by macOS`** when the driver installer runs | Copy the table from Linux on the same computer (`/sys/firmware/acpi/tables/VFCT`) and pass it with `--vfct`. Each computer needs its own. [Details](docs/TROUBLESHOOTING.md#vfct-table-not-published-by-macos-in-the-driver-installer) |
| **OpenCore menu waits for a key forever** at every boot | Set `Misc` > `Boot` > `Timeout` to `5` in `config.plist`; with `0` the menu has no countdown. [Details](docs/TROUBLESHOOTING.md#opencore-menu-waits-for-a-key-forever) |
| **A game using OpenGL freezes the screen** (seen with SuperTuxKart up to `v0056`) | Install `v0057` or newer: the same game runs on OpenGL at 115.7 to 118.2 frames per second. [Details](docs/TROUBLESHOOTING.md#a-game-using-opengl-freezes-the-screen) |
| **The screen freezes under heavy load** (seen with a page of very large photos, up to `v0059`) | Install `v0060` or newer. [Details](docs/TROUBLESHOOTING.md#the-screen-freezes-under-heavy-load) |
| **Gray gradients show in 3 or 4 bands** on a 6-bit panel | Install `v0064` or newer and add `-rmbdither` to the boot-args. [Details](docs/TROUBLESHOOTING.md#gray-gradients-show-in-bands) |
| **No graphics acceleration on macOS Tahoe 26** (up to `v0064`) | Install `v0065` or newer: its installer adds the boot-arg macOS 26 needs. [Details](docs/TROUBLESHOOTING.md#no-graphics-acceleration-on-macos-tahoe-26) |
| **No sound on macOS Tahoe 26** | macOS 26 has no `AppleHDA`: add `SimpleHDA.kext` after `AppleALC.kext`. [Details](docs/TROUBLESHOOTING.md#no-sound-on-macos-tahoe-26) |
| **No brightness control** for the internal panel | Install `v0065` or newer with `--brightness`. [Details](docs/TROUBLESHOOTING.md#no-brightness-control-for-the-internal-panel) |
| The graphics driver installer stops, or macOS does not boot after it | [Common problems](docs/INSTALL.md#common-problems) and [If it does not boot](docs/INSTALL.md#if-it-does-not-boot) |

Full guide: **[Hackintosh troubleshooting](docs/TROUBLESHOOTING.md)**. The driver installation command by command, with the way back: **[Installing the driver by hand](docs/MANUAL-INSTALL.md)**.

---

## Hardware & Silicon Profile

| Component | Specification |
|---|---|
| **Host Machine** | Lenovo IdeaPad 1 (`82X5`), AMD Ryzen 5 7520U (Mendocino) |
| **PCI ID & Spoof Target** | `1002:1506` → spoofed as `1002:73ff` (Navi 23 / AMD Radeon RX 6600) |
| **Graphics Core** | **GC 10.3.7** — `1 SE`, `1 SA`, `1 RB`, **`2 Compute Units`** (`TTL: SE=1, SA/SE=1, numActiveRB=1, numActiveCU=2`) |
| **Display Engine** | **DCN 3.1.6** — internal eDP panel BOE `NT156WHM-N44` (`1366×768 @ 60 Hz`) |
| **Firmware** | **PSP & SMU 13.0.8** |
| **Video Memory** | `2048 MB` UMA reserved from system RAM |

---

## Capabilities & Milestone Matrix

> **Patch numbering note:** The kext log label (`kext patch 00NN`) exists from patch `0016` on and follows the patch number up to `0028` (patch `0018` keeps label `0017`); it diverges from `0028b` onward across the **63 patch files** (`0001`–`0063`). `0047` is kext label `0041`; `0049` adds the authorship notice, `0050` sets kext label `0042` and `0051` (PCI revision `C2`, Ryzen 3 7320U) sets kext label `0043`; `0052` to `0059` keep it, `0060` sets kext label `0060` and `0061`, `0062` and `0063` each set the label of their own number. See [`docs/porte-610m/patches/README.md`](docs/porte-610m/patches/README.md) for the label after each patch and [`CHANGELOG.md`](CHANGELOG.md) for the history.

| Capability | Status | Kext Label |
|---|---|---|
| GPU Firmware (`PSP`, `RLC`, `TMR`) & Virtual Memory (`GART`, `UTCL2`) | ✅ | `0020–0022` |
| Apple Hardware Accelerator (`powerUpHW`, `GFX` & `SDMA` engines) | ✅ | `0024` |
| MSI Interrupts & IH Ring (~1.8 ms Metal completion, automatic boot init) | ✅ | `0025–0026` |
| Internal eDP Panel via UEFI GOP Mode Inheritance (`1366×768 @ 60 Hz`) | ✅ | `0027–0028e` |
| OpenGL 3D Acceleration (macOS Chess) | ✅ | `0034` |
| **Metal 3D Rendering** (animated *Macintosh* & *Sequoia* wallpapers, 3D/compute shaders) | ✅ | **`0035`** |
| **SMU Dynamic Clock Boost** (`GFXCLK` scaling up to **1900 MHz** under load) | ✅ | `0036` |
| **GPU-Composited Internal Display** (`AGDC`, `OTG0` timings, `HUBP0` linear page-flip; `WindowServer` ~3% CPU) | ✅ | **`0037–0041`** |

The features below came after label `0043`, which patches `0052` to `0059` keep, so they are listed by patch and release. All were measured on the Lenovo 82X5 with macOS 15.8.5, and the last two with macOS 26.7.5:

| Capability | Status | Patch | Release |
|---|---|---|---|
| **H.264 and HEVC hardware video** (`-rmbvcn`): decode 632.6 and 551.7 frames per second, encode 187.4 and 155.8; Hackintosh Video Tools 20 of 20 | ✅ | `0053`, `0055`, `0058` | `v0053`, automatic from `v0058` |
| **Display tick on the vertical blank** (`-rmbvblsync`): 60.00 ticks per second on a 60.00 Hz panel | ✅ | `0054` | `v0054` |
| **Sensors** (`-rmbsensors`): die temperature, GFX and fabric clocks in the `RMBSensors` dictionary | ✅ | `0056`, `0059` | `v0056` |
| **OpenGL 4.1 games** (SuperTuxKart 1.5 at 115.7 to 118.2 frames per second, 0 hangs) | ✅ | `0057` | `v0057` |
| **Interrupts under heavy load** (about 710,000 Metal command buffers, 0 errors) | ✅ | `0060` | `v0060` |
| **Smooth gradients on 6-bit panels** (`-rmbdither`): 6-bit spatial dithering in the display engine, [before and after](docs/TROUBLESHOOTING.md#gray-gradients-show-in-bands) | ✅ | `0061` | `v0064` |
| **macOS Tahoe 26**: Metal on macOS 26.7.5 (12 of 12 preflight checks, `Metal: Supported`) | ✅ | `0062` | `v0065` |
| **Panel brightness** (`-rmbgopbl` with `SSDT-PNLF-FZ.aml`): the macOS slider drives the backlight of the internal panel | ✅ | `0063` | `v0065` |

---

## Technical Deep Dives

### 1. Solving the 2-CU Metal 3D Hang (`0033` → `0035`)

Animated 3D scenes originally locked up the GPU the exact same way every time: the command processor finished the IB and waited forever for draw completion. Three targeted measurements isolated the root cause:

1. **`0033`**: Confirmed shader binaries in memory were intact and ruled out CPU-to-VRAM `HDP` flush issues.
2. **`0034`**: Sampled live GPU state during the hang — **zero active waves** on the GPU. The `SPI` wave-launch block never even started.
3. **Apple Metal vs. Mesa**: Apple's user-space Metal driver (`amdMtl_GFX10_InitStaticHwRegs`) enables parameter-cache oversubscription (`GE_PC_ALLOC = 0x3ff`) without checking `late_alloc`. With only **2 CUs**, that deadlocks wave launch; Mesa (`radeonsi`) programs `0x7e` on Mendocino.

Patch **`0035`** rewrites **18 bytes** of `amdMtl_GFX10_InitStaticHwRegs` in the `dyld` shared cache at load time to emit `0x7e`, immediately bringing 3D rendering back to life.

*(Technical note: `0x7e` disables oversubscription and reduces cache lines; the earlier `0031` test with 256 lines and oversubscription still enabled via `0x1ff` continued to hang, pointing directly to oversubscription.)*

### 2. GPU-Composited Display Without Apple DAL (`0037` → `0041`)

Getting `WindowServer` off ~49% CPU software compositing required wiring the Apple Graphics Device Control (`AGDC`) and physical display scanout path directly to Mendocino's `DCN 3.1.6` hardware:

```text
createAgdc (-rmbagdc)
 └─ scaler capability 0x711
     └─ getLinkConfig 0x921 (IODetailedTimingInformationV2 built live from OTG0: 1366×768, total 1592×798, 60 Hz, 76,224,960 Hz)
         └─ 'amtr' transactions & flip+0x08 polling (-rmbgopflip)
             └─ HUBP0 (0x3aca / 0x3acb) physical scanout
```

With tiled `64KB_R_X` surfaces, the panel repeated scanlines because UEFI GOP had initialized request/swath/DET state for linear scanout. Patch `0047` (kext label **`0041`**, `-rmbgoplinear`) forces display surfaces (`ADDR2_SURFACE_FLAGS` bit `5`, `display`, verified against Mesa's `addrinterface.h`) to linear mode inside `getPreferredSwizzleMode2`, delivering clean, tear-free Metal composition on the internal panel.

---

## Architecture & Boot Configuration

```text
OpenCore (EFI/OC)
 ├─ DeviceProperties (GPU)
 │   ├─ device-id: 0x73ff (Navi 23)
 │   ├─ model: "AMD Radeon RX 6600"
 │   └─ ATY,bin_image: native Mendocino VBIOS (102-MENDOCINO-006, 46,592 bytes)
 │                     with PCIR header device-id patched to 73ff
 ├─ boot-args: rmbstage=3 -rmbfbstubs -rmbirqauto -rmbgopfb -rmbpcalloc7e -rmbagdc -rmbgopflip -rmbgoplinear
 └─ Lilu + RembrandtGfx (63 patches over upstream 87a01b5)
     ├─ stage 3: GPU firmware, memory & graphics core initialized per Linux amdgpu
     ├─ 4a: framebuffers registered & Apple hardware accelerator enabled
     ├─ gopfb: internal panel inherits UEFI GOP mode without Apple DAL, wired via AGDC + HUBP0 linear flip
     └─ umdpatch: runtime dyld shared-cache fixes for Apple's user-space Metal driver
```

> [!WARNING]
> **Kernel-level GPU modifications.** This driver modifies GPU firmware loading, memory translation, and runtime Metal driver behavior. Although now capable of running as the main `EFI/OC` boot configuration, always keep a clean fallback OpenCore entry (`EFI/OC-NORMAL` or a bootable USB backup) ready when testing or updating patches.

---

## Repository Map

| Path | Contents |
|---|---|
| [`README.pt-BR.md`](README.pt-BR.md) | This page in Brazilian Portuguese |
| [`docs/INSTALL.md`](docs/INSTALL.md), [`installer/`](installer/) | Installation guide and the installer (`install-610m.sh`, `check-610m.sh`, `radeon610m.py`); options in [`installer/README.md`](installer/README.md) |
| [`docs/MANUAL-INSTALL.md`](docs/MANUAL-INSTALL.md) | The driver installation command by command, with the second copy of the EFI and the way back through Linux |
| [`docs/tree.md`](docs/tree.md) | The OpenCore EFI folder of the reference machine as a tree: what each file is for and which ones the Radeon 610M needs |
| [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) | Hackintosh troubleshooting: problems during the macOS Sequoia installation and what to do |
| [`docs/porte-610m/`](docs/porte-610m/) | The port: patch series, build and lab scripts, research tools and generated tables, with an index in [`docs/porte-610m/README.md`](docs/porte-610m/README.md) |
| [`docs/porte-610m/patches/`](docs/porte-610m/patches/) | All 63 patches in the series, applicable via `git am` onto upstream `87a01b5`; [index](docs/porte-610m/patches/README.md) with date, subject and kext label of each |
| [`docs/porte-610m/setup/build-mac.sh`](docs/porte-610m/setup/build-mac.sh) | Builds the kext natively on macOS 15.8.1 |
| [`docs/porte-610m/setup/`](docs/porte-610m/setup/) | The other build script (milestones M1 to M3 on Linux) and the lab scripts that armed, booted and checked each stage on the development machine ([index](docs/porte-610m/setup/README.md)) |
| [`docs/porte-610m/tools/`](docs/porte-610m/tools/) | Research tools: video BIOS and firmware readers, Linux register header tools, display table generators, the IP discovery parser test and the log cutter ([index](docs/porte-610m/tools/README.md)) |
| [`docs/porte-610m/tools-fzmacinstall/`](docs/porte-610m/tools-fzmacinstall/) | Boot diagnosis, one-boot video experiment and `kc-le.py`, the reader of kexts inside a macOS Kernel Collection ([index](docs/porte-610m/tools-fzmacinstall/README.md)) |
| [`docs/porte-610m/generated/`](docs/porte-610m/generated/) | Generated DCN 3.1.6 tables: register remap from DCN 3.0.2 and the valid PHY register bitmap ([index](docs/porte-610m/generated/README.md)) |
| [`docs/porte-610m/patches-nuvem-2311/`](docs/porte-610m/patches-nuvem-2311/) | Four stand-alone patches of 23 and 24 Nov 2026, kept as a record ([index](docs/porte-610m/patches-nuvem-2311/README.md)) |
| [`video/`](video/) | Five videos of the Radeon 610M on macOS Sequoia, in English and in Brazilian Portuguese |
| [`tests/`](tests/) | Hackintosh Video Tools, the program that tests graphics and video acceleration, with what each test does (CC BY 4.0) |
| [`tools/`](tools/) | `metal-bench.swift`, the Metal compute benchmark behind the GFLOPS figure, and `fz-ciclo.sh`, the hands-free test cycle ([index](tools/README.md)) |
| [`third_party/mendocino/`](third_party/mendocino/) | Source of MendocinoPowerManagement (CPU idle for the Ryzen 5 7520U, by HarveyYasuo), built by CI and installed with `install-610m.sh --power` |
| [`CHANGELOG.md`](CHANGELOG.md) | Detailed patch-by-patch changelog and kext label mapping |
| [`CREDITS.md`](CREDITS.md) | Full origins, attributions, and license compliance audit |
| [`AGENTS.md`](AGENTS.md) | Rules for AI agents working on the repository |
| [`AUTHORS.md`](AUTHORS.md) | Authorship and copyright of the 610M port, and what a redistribution must keep |
| [`CITATION.cff`](CITATION.cff) · [`.zenodo.json`](.zenodo.json) | How to cite the project: author, ORCID, license and origins; data of the Zenodo record. DOI for all versions: [10.5281/zenodo.25740290](https://doi.org/10.5281/zenodo.25740290) |

---

## Credits & Licenses

- **MendocinoPowerManagement** (CPU idle for the Ryzen 5 7520U): [HarveyYasuo/hp-14-em0021la-sequoia](https://github.com/HarveyYasuo/hp-14-em0021la-sequoia), GPL-2.0, source in [`third_party/mendocino/`](third_party/mendocino/).
- **RembrandtGfx** (Radeon 680M base driver): [caoshiyuan0211-blip/winmax2-2022-6800u-hackintosh](https://github.com/caoshiyuan0211-blip/winmax2-2022-6800u-hackintosh) ([GPL-2.0](LICENSE)).
- **Radeonized** (680M driver): [FranciumOS-org/Radeonized](https://github.com/FranciumOS-org/Radeonized) (MIT) — ported logic and findings used in the display stage (`OTG0` timings, `AGDC` responses, framebuffer readback, linear surface handling).
- **Lilu** & **OpenCore**: [acidanthera/Lilu](https://github.com/acidanthera/Lilu) & [acidanthera/OpenCorePkg](https://github.com/acidanthera/OpenCorePkg) (BSD-3-Clause).
- **Linux `amdgpu` & Mesa**: Hardware programming reference for Mendocino (`GC 10.3.7`, `DCN 3.1.6`, `GE_PC_ALLOC`, `ADDR2_SURFACE_FLAGS`).
- **610M Port Author**: **Roger Luft** ([about.rogerluft.com.br](https://about.rogerluft.com.br/?lang=en) · [@RLuf](https://github.com/RLuf) · [GitHub Sponsors](https://github.com/sponsors/RLuf)), with `opus-fable`. Full origins and license notices: [`CREDITS.md`](CREDITS.md).

Copyright (C) 2026 Roger Luft. Licensed under the [GPL-2.0](LICENSE): copies, forks and repackagings keep the copyright notices, the license and the credits ([`AUTHORS.md`](AUTHORS.md)).

---

## Related Repositories

- [**RLuf/fzmacinstall**](https://github.com/RLuf/fzmacinstall): installer that prepares a disk with Apple's recovery and an OpenCore EFI generated for the target hardware; it installed macOS on the machine this port was developed on.
- [**RLuf/fzmacscript**](https://github.com/RLuf/fzmacscript): legacy Mac OS X 10.6 on Proxmox VE virtual machines.

---

And give Raycast a try! Raycast Pro — exclusive promo link: **[FREE TRIAL](https://www.raycast.com/pricing?via=rlpromo&plan=pro&subscription_interval=month#pricing)** — subscriptions through this link help sustain the project's development and technical support.

<a href="https://www.raycast.com/pricing?via=rlpromo&plan=pro_plus&subscription_interval=year#pricing"><img src="https://fz1sd71lwhbqy6sh.public.blob.vercel-storage.com/press/images/logo/raycast-appicon.png?download=1" width="48" height="48" alt="Raycast"></a>
