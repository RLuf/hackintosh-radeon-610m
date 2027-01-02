<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
# Hackintosh troubleshooting: installing and running macOS Sequoia and macOS Tahoe

What to do when the macOS Sequoia installation, started from Apple's recovery through OpenCore, stops or seems to freeze, when the screen freezes or shows gradients in bands with the Radeon 610M driver running, and when macOS Tahoe 26 comes up without graphics acceleration, sound or brightness control. Observed on the reference machine, a Lenovo IdeaPad 1 `82X5` (Ryzen 5 7520U, Radeon 610M), whose installation finished on December 22, 2026.

Five of these problems in one video, *Five things that stop the installation, and what fixed each one*: [English](https://github.com/RLuf/hackintosh-radeon-610m/blob/main/video/radeon610m-install-troubleshooting-en.mp4) · [YouTube](https://youtu.be/sQi3ojADHBY) (from January 3, 2027); [Portuguese](https://github.com/RLuf/hackintosh-radeon-610m/blob/main/video/radeon610m-install-troubleshooting-pt.mp4) · [YouTube](https://youtu.be/AcYzOSucDp0) (from January 8, 2027).

| Symptom | What to do |
|---|---|
| [`PKDownloadError error 8`](#pkdownloaderror-error-8-while-installing-macos) during the countdown | Start the installation again and leave the computer untouched until it restarts |
| [Long freeze after the first 5 to 10 lines](#macos-installer-freezes-after-the-first-lines-of-the-first-boot) of the installer's first boot | Wait; the boot continues |
| [Apple Account screen](#skip-the-apple-account-during-the-macos-setup) in the setup after the installation | Skip it: **Set Up Later**, then **Skip** |
| [White desktop background](#white-desktop-background-after-installing-macos-sequoia) after the installation finishes | Install the [Radeon 610M driver](INSTALL.md): the animated wallpaper needs graphics acceleration |
| [`VFCT table: NOT published by macOS`](#vfct-table-not-published-by-macos-in-the-driver-installer) when the driver installer runs | Copy the table from Linux on the same computer and pass it with `--vfct` |
| [OpenCore menu waits for a key forever](#opencore-menu-waits-for-a-key-forever) at every boot | Set `Misc` > `Boot` > `Timeout` to `5` in `config.plist` |
| [A game using OpenGL freezes the screen](#a-game-using-opengl-freezes-the-screen) | Install `v0057` or newer |
| [The screen freezes under heavy load](#the-screen-freezes-under-heavy-load) | Install `v0060` or newer |
| [Gray gradients show in bands](#gray-gradients-show-in-bands) on a 6-bit panel | Install `v0064` or newer and add `-rmbdither` to the boot-args |
| [No graphics acceleration on macOS Tahoe 26](#no-graphics-acceleration-on-macos-tahoe-26) with `v0064` or older | Install `v0065` or newer |
| [No sound on macOS Tahoe 26](#no-sound-on-macos-tahoe-26) | Add `SimpleHDA.kext` after `AppleALC.kext` |
| [No brightness control](#no-brightness-control-for-the-internal-panel) for the internal panel | Install `v0065` or newer with `--brightness` |

For other problems with the graphics driver and its installer, see [Common problems](INSTALL.md#common-problems) in the installation guide.

---

## PKDownloadError error 8 while installing macOS

**Symptom.** *Reinstall macOS Sequoia* stops during the countdown with:

```text
The operation couldn't be completed. (PKDownloadError error 8.)
```

**When it happens.** The error appeared when the computer was touched during the countdown: a pointer movement or a click. Left alone for as long as it needed, the installation went through.

**What to do**

1. Start *Reinstall macOS Sequoia* again and choose the same volume.
2. Once the countdown starts, do not touch the mouse, trackpad or keyboard until the computer restarts by itself.
3. Ignore the time shown. The estimate is very imprecise: it can stand still or jump while the installation keeps going.

**Possible cause.** The interaction triggers a watchdog in the installer, which ends in a timeout and reports the download as failed.

**Where to look.** The installer records the error in its log. In the recovery, open it with **Window** > **Installer Log**; on the installed macOS, run in Terminal:

```bash
grep -nEi "PKDownloadError|watchdog|timed out|timeout" /var/log/install.log | tail -40
```

## macOS installer freezes after the first lines of the first boot

**Symptom.** On the first boot of the installer, after you choose the entry and confirm, the screen prints about 5 to 10 lines and then stands still for a long time. It does not happen every time: on other boots of the same machine it goes straight through.

**What to do.** Wait, without turning the computer off. The boot continues by itself.

**Possible cause.** The search for USB devices at that point of the boot. To shorten it, leave connected only what the installation needs: the installation disk, the network adapter, and the keyboard and mouse if they are external.

**When it is a different problem.** If the last line on the screen is `[EB|#LOG:EXITBS:START]`, the kernel has not started yet and waiting does not help. See [Boot-hang diagnosis](https://github.com/RLuf/fzmacinstall#5-boot-hang-diagnosis-slide-providemaxslide-and-hfsplusefi) in `fzmacinstall` and [Dortania's page on that line](https://dortania.github.io/OpenCore-Install-Guide/troubleshooting/extended/kernel-issues.html#stuck-on-eb-log-exitbs-start).

## Skip the Apple Account during the macOS setup

On the first start after the installation, the setup assistant asks you to sign in to an Apple Account (formerly Apple ID) or create one. **Do neither at this point:**

1. On the Apple Account sign-in screen, choose **Set Up Later** (some versions show **Skip**).
2. Confirm with **Skip**.
3. Create the computer's local user and finish the setup.

macOS works with the local user alone. The account can be added at any time in **System Settings** > **Sign in**, at the top of the sidebar.

## White desktop background after installing macOS Sequoia

**Symptom.** The installation finishes, the desktop opens and the background is white, with no icons on it.

**Cause.** The animated wallpaper of macOS Sequoia is drawn by the GPU with Metal. Before the graphics driver is installed there is no acceleration, so the wallpaper is not drawn and the background stays white. The installation itself is fine.

**What to do.** Install the Radeon 610M driver with the [installation guide](INSTALL.md). With the driver, the animated *Sequoia* and *Macintosh* wallpapers run on the reference machine. To have a background before that, choose a still picture or a color in **System Settings** > **Wallpaper**.

---

## VFCT table: NOT published by macOS, in the driver installer

**Symptom.** The Radeon 610M driver installer (`install-610m.sh`) stops in its first step:

```text
== Machine
   GPU 1002:1506: PciRoot(0x1)/Pci(0x8,0x1)/Pci(0x0,0x0)
   VFCT table: NOT published by macOS (use --vfct with a copy; see the guide)
   ok  GPU path: PciRoot(0x1)/Pci(0x8,0x1)/Pci(0x0,0x0)

STOPPED: the VFCT table (video BIOS) is missing. Pass --vfct FILE (the guide explains how to get it).
```

**What it is.** `VFCT` is the ACPI table in which the computer's firmware keeps the video BIOS of the Radeon 610M. The installer builds from it the ROM the driver loads. It reads the table from macOS; when macOS does not list it, the installer needs a copy of the table in a file.

**Where it was seen.** On the reference machine with macOS Sequoia 15.8.5 (24H350) and driver v0044: `ioreg` showed no `ACPI Tables` property. To check on yours (it prints `0` when the table is not there):

```bash
ioreg -l -w0 -r -c AppleACPIPlatformExpert -d 1 | grep -c '"VFCT"'
```

**What to do.**

1. Start Linux **on the same computer**: one installed beside macOS, or a live USB such as Ubuntu.
2. Copy the table to a file:

   ```bash
   sudo cp /sys/firmware/acpi/tables/VFCT ~/VFCT.bin
   ```

3. Put `VFCT.bin` where macOS can read it, such as a USB stick formatted as FAT32 or exFAT, and back in macOS copy it to `Downloads`.
4. Run the installer with the file:

   ```bash
   bash install-610m.sh --vfct ~/Downloads/VFCT.bin
   ```

   The first step still prints the `NOT published` line, and the installer goes on with the file: `ROM ready: ... (46592 bytes, VRAM 2048 MB)` on the reference machine. Add `--apply` to install.

**Each computer needs its own table.** The file carries the video BIOS of the computer it was copied from. Copy it from the computer that will run the driver; a file from another model, or from someone else's machine, is another video BIOS. The installer checks that the file is a `VFCT` table and that it has a `1002:1506` image before using it.

The whole installation, command by command, is in [Installing the driver by hand](MANUAL-INSTALL.md).

---

## OpenCore menu waits for a key forever

**Symptom.** At every boot the OpenCore menu stays on the screen until a key is pressed, so the computer never starts macOS by itself, for example after a restart asked from Terminal.

**Cause.** `Misc` > `Boot` > `Timeout` is `0` in `EFI/OC/config.plist`. With `0` the menu has no countdown. Measured on the reference machine: with `0` the menu waited for a key; with `5` it started the default entry by itself after 5 seconds.

**What to do.** Set the timeout to 5 seconds, with the EFI partition mounted (replace `EFI` with the name your EFI partition has under `/Volumes`):

```bash
sudo plutil -replace Misc.Boot.Timeout -integer 5 /Volumes/EFI/EFI/OC/config.plist
```

---

## A game using OpenGL freezes the screen

**Symptom.** With the Radeon 610M driver up to `v0056`, a game that draws with OpenGL stops the screen. Seen on the reference machine with SuperTuxKart 1.5 on its OpenGL renderer.

**What to do.** Install [`v0057`](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0057) or newer. The boot-arg it uses, `-rmbpcalloc7e`, is already among the ones the installer writes. If the screen is stopped, restart the computer first.

**What was measured.** With `v0057` on the reference machine (macOS 15.8.5), SuperTuxKart 1.5 on OpenGL 4.1 ran four 60 s profile runs at 115.7 to 118.2 frames per second with no GPU hang. Details in [OpenGL from `v0057`](INSTALL.md#opengl-from-v0057).

---

## The screen freezes under heavy load

**Symptom.** With the Radeon 610M driver up to `v0059`, the screen freezes while the GPU is under heavy load. Reproduced on the reference machine (macOS 15.8.5) while scrolling a page of sixty 4000 x 3000 photos in Firefox with Apple Maps open.

**What to do.** Install [`v0060`](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0060) or newer: interrupts keep running under heavy load. If the screen is stopped, restart the computer first.

**What was measured.** With `v0060` on the same machine, about 710,000 Metal command buffers completed under a load generator with 0 errors. The same photos, a WebGL 2 page and Apple Maps open together ran for 4 minutes in Firefox and 3 min 46 s in Chrome with no error line in the driver log.

**If it still freezes.** Open an [issue](https://github.com/RLuf/hackintosh-radeon-610m/issues) with the release installed, the macOS version, the program in use, `/private/var/log/rmb-msgbuf.log` and any `.gpuRestart` file from `/Library/Logs/DiagnosticReports`.

---

## Gray gradients show in bands

**Symptom.** A soft gradient shows as 3 or 4 flat bands instead of a continuous tone. Seen on the reference machine in the gray header of **System Settings** > **Displays**, with any color profile. A screenshot of the same window is smooth, because it is taken before the step that causes the bands.

![System Settings > Displays before the patch (simulated 6-bit bands) and after it (actual screenshot)](gradient-6-bit-before-after.png)

*BEFORE is simulated: the 6-bit bands are recreated from the real screenshot, with 4 times the contrast to highlight them, because a screenshot is taken before the panel step and does not record them. AFTER is the real screenshot with the patch, unmodified.*

**Cause.** The panel (BOE `NT156WHM-N44`) has 6 bits, 64 levels, per color, and the image has 8. Dithering mixes neighboring pixels to hide the difference. Read in the driver log on the reference machine: the link to the panel runs at 6 bits per color, and the firmware leaves the dithering of the display engine on, but set for 8 bits (`FMT_BIT_DEPTH_CONTROL` `0x911`), which does nothing for a 6-bit panel.

**What to do.**

1. Install [`v0064`](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0064) or newer.
2. With the EFI partition mounted (replace `EFI` with the name your EFI partition has under `/Volumes`), keep a copy of `config.plist` and add `-rmbdither` to the boot-args:

   ```bash
   P=/Volumes/EFI/EFI/OC/config.plist
   K=:NVRAM:Add:7C436110-AB2A-4BBB-A880-FE41995C9F82:boot-args
   cp "$P" ~/config-before-dither.plist
   sudo /usr/libexec/PlistBuddy -c "Set $K $(/usr/libexec/PlistBuddy -c "Print $K" "$P") -rmbdither" "$P"
   /usr/libexec/PlistBuddy -c "Print $K" "$P"
   ```

3. Restart and check the log:

   ```bash
   grep "gopfb: dither" /private/var/log/rmb-msgbuf.log | tail -2
   ```

   On the reference machine it prints:

   ```text
   gopfb: dither: found FMT0 CONTROL 1300 BIT_DEPTH_CONTROL 911 (truncate 1 depth 1, spatial 1 depth 1, temporal 0) SEEDS 0 99 dd; OPP 0; DP0 PIXEL_FORMAT 0 (component depth 0)
   gopfb: dither: 6-bit spatial dithering ON, FMT0 BIT_DEPTH_CONTROL reads c123
   ```

The installer writes the standard boot-args, so add `-rmbdither` again after running it. To turn the feature off, take the word out and restart. `-rmbdither` is for panels with 6 bits per color.

**Tested on.** Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U), BOE `NT156WHM-N44`, 1366x768, macOS Sequoia 15.8.5: with the boot-arg the header is a continuous gradient on the screen.

---

## No graphics acceleration on macOS Tahoe 26

**Symptom.** On macOS Tahoe 26 with the driver of `v0064` or older, the desktop comes up without acceleration. The driver log has one of the 12 stage 3 checks failing, and after it the hardware initialization stays blocked:

```text
stage 3 preflight: HWLibs parsed GC 10.3.7 -> 10.3.3 -> 10.3.4: FAIL
stage 3: ttl_hw_init BLOCKED by the preflight, returning 0 (false) without running Apple's code
```

**Cause.** In the `AMDRadeonX6000HWLibs` of macOS 26.7.5 the version readers of other blocks (DMCU, DMCUB) share the address of the one of the graphics core, so 14 more functions reach the driver's hook; on macOS 15.8.5 only the 3 graphics core functions do. The reading `0x30102` of the display core (DCN 3.1.2) took the place of the graphics core version in the check.

**What to do**

1. Install `v0065` or newer with [the installer](INSTALL.md). Patch `0062` keeps only the graphics core readings for the check, and the installer adds the boot-arg `-rmbgfxbeta`, which lets the kext load on macOS 26.
2. Restart and check the log:

   ```bash
   grep -E "gc_get_hw_version|preflight passed" /private/var/log/rmb-msgbuf.log | tail -3
   ```

   On the reference machine it prints:

   ```text
   gc_get_hw_version: GC a0303, presenting as 10.3.4
   gc_get_hw_version: reading 30102 is from another block, passed through
   stage 3: preflight passed, hardware init allowed
   ```

**Tested on.** Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U), macOS Tahoe 26.7.5 (25G450): the 12 checks pass and macOS reports `Metal: Supported`.

---

## No sound on macOS Tahoe 26

**Symptom.** On macOS Tahoe 26 there is no sound device in **System Settings** > **Sound**, with the same `AppleALC.kext` and `alcid` that give sound on macOS Sequoia.

**Cause.** macOS 26 does not bring `AppleHDA`, the Apple driver that `AppleALC.kext` patches. The audio controller is left without a driver.

**What to do**

1. Add `SimpleHDA.kext` to the EFI, right after `AppleALC.kext` in `Kernel` > `Add`, with `MinKernel` `25.0.0`.
2. Turn on `Kernel` > `Quirks` > `DisableLinkeditJettison` and keep `alcid=11` in the boot-args.
3. Restart.

The download, its SHA-256 and each value are in [Sound on macOS Tahoe](INSTALL.md#sound-on-macos-tahoe).

**Tested on.** Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U, codec Realtek ALC257), macOS Tahoe 26.7.5, `Lilu` 1.7.2, `AppleALC` 1.9.8, `SimpleHDA` 1.0.3: macOS lists the internal speakers, the internal microphone and the line input.

---

## No brightness control for the internal panel

**Symptom.** **System Settings** > **Displays** has no brightness slider for the internal panel, and the screen stays at the level the firmware left.

**Cause.** The firmware tables of the laptop have no backlight device, so macOS builds a plain display without brightness control, and the driver did not answer the panel type or the level.

**What to do**

1. Install `v0065` or newer with the option `--brightness`:

   ```bash
   bash install-610m.sh --brightness --apply
   ```

   It copies `SSDT-PNLF-FZ.aml` to `EFI/OC/ACPI`, adds it to `ACPI` > `Add` and adds the boot-arg `-rmbgopbl`.
2. Restart and move the slider in **System Settings** > **Displays**. The log shows each level:

   ```bash
   grep -E "panel brightness|bl: level" /private/var/log/rmb-msgbuf.log | tail -3
   ```

   On the reference machine it prints:

   ```text
   gopfb: panel brightness on (-rmbgopbl)
   bl: level 10000: BL_PWM_CNTL c000fa00 -> c000fa00 (period fa0 bits 12, pending polls 34)
   bl: level 65d1: BL_PWM_CNTL c000fa00 -> c0006360 (period fa0 bits 12, pending polls 167)
   ```

The details are in [Panel brightness](INSTALL.md#panel-brightness).

**Tested on.** Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U), BOE `NT156WHM-N44`, macOS Tahoe 26.7.5: the screen follows each step of the slider.

---

Did you hit something else? Open an [issue](https://github.com/RLuf/hackintosh-radeon-610m/issues) with the computer model, the macOS version and a photo of the last lines on the screen.

Radeon 610M macOS port by **Roger Luft** ([@RLuf](https://github.com/RLuf)) · [GPL-2.0](../LICENSE) · credits and origins in [CREDITS.md](../CREDITS.md)
