<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
# EFI folder structure

What is inside the OpenCore EFI of the reference machine, a Lenovo IdeaPad 1 `82X5` (Ryzen 5 7520U, Radeon 610M) running macOS Sequoia 15.8.5 with the Radeon 610M driver, and what each file is for. Read from the EFI partition of that machine on December 26, 2026.

The mark on the right says who needs each item:

| Mark | Meaning |
|---|---|
| `[610M]` | The Radeon 610M driver. Needed on every computer that uses it; the [installer](INSTALL.md) puts it in place. |
| `[boot]` | The base that starts macOS on this AMD laptop. |
| `[laptop]` | Hardware of this laptop: battery, audio, keyboard, touchpad, Wi-Fi, Bluetooth. Another model may need other files. |

```text
EFI partition (FAT32)
└── EFI/
    ├── BOOT/
    │   └── BOOTx64.efi                     starts OpenCore                  [boot]
    └── OC/
        ├── OpenCore.efi                    the boot loader                  [boot]
        ├── config.plist                    OpenCore settings, iMacPro1,1    [boot] [610M]
        ├── ACPI/
        │   ├── SSDT-EC-USBX-LAPTOP.aml     embedded controller, USB power   [boot]
        │   ├── SSDT-CPUR-FZ.aml            processor objects for macOS      [boot]
        │   └── SSDT-I2CSTA-FZ.aml          turns the I2C touchpad on        [laptop]
        ├── Drivers/
        │   ├── OpenRuntime.efi             OpenCore runtime services        [boot]
        │   ├── OpenHfsPlus.efi             reads HFS+ (macOS recovery)      [boot]
        │   └── ResetNvramEntry.efi         "Reset NVRAM" in the menu        [boot]
        ├── Tools/
        │   └── OpenShell.efi               UEFI shell                       [boot]
        └── Kexts/
            ├── Lilu.kext                   base of the plugins below        [610M] [boot]
            ├── RembrandtGfx.kext           ** RADEON 610M DRIVER **         [610M]
            ├── VirtualSMC.kext             SMC emulation                    [boot]
            ├── AppleMCEReporterDisabler.kext  for AMD with iMacPro1,1       [boot]
            ├── NVMeFix.kext                NVMe SSD                         [laptop]
            ├── SMCBatteryManager.kext      battery                          [laptop]
            ├── ECEnabler.kext              battery readings                 [laptop]
            ├── AppleALC.kext               audio                            [laptop]
            ├── VoodooPS2Controller.kext    keyboard                         [laptop]
            │   └── Contents/PlugIns/
            │       ├── VoodooInput.kext
            │       ├── VoodooPS2Keyboard.kext
            │       ├── VoodooPS2Mouse.kext
            │       └── VoodooPS2Trackpad.kext
            ├── VoodooI2C.kext              I2C touchpad                     [laptop]
            │   └── Contents/PlugIns/
            │       ├── VoodooGPIO.kext
            │       ├── VoodooI2CServices.kext
            │       └── VoodooInput.kext
            ├── VoodooI2CHID.kext           I2C touchpad                     [laptop]
            ├── FzWiFi.kext                 Realtek Wi-Fi (10ec:c822)        [laptop]
            ├── IOSkywalkFamily.kext        Wi-Fi support                    [laptop]
            ├── IO80211FamilyLegacy.kext    Wi-Fi support                    [laptop]
            ├── AMFIPass.kext               Wi-Fi support                    [laptop]
            ├── RealtekBluetoothFirmware.kext  Bluetooth                     [laptop]
            ├── BlueToolFixup.kext          Bluetooth                        [laptop]
            └── ECM-Override.kext           USB network adapters             [laptop]
```

This laptop also starts Linux, so its EFI partition holds the Linux boot folders and the maker's BIOS folder next to `OC`. They are not part of the macOS setup and are left out here.

## The Radeon 610M part

On a macOS Sequoia or macOS Tahoe that already boots through OpenCore, the driver adds three things:

| Where | What |
|---|---|
| `EFI/OC/Kexts/` | `RembrandtGfx.kext`, and `Lilu.kext` when it is missing |
| `config.plist` > `Kernel` > `Add` | `RembrandtGfx.kext`, right after `Lilu.kext` |
| `config.plist` > `DeviceProperties` and `boot-args` | the video BIOS, the device ID and the driver's boot-args, listed in [Step 4 of the installation guide](INSTALL.md#step-4--install) |

`install-610m.sh --apply` does all of it and first copies the EFI. When there is room, it also leaves the previous `EFI/OC` in the same partition as `EFI/OC-backup-610m`. With `--power`, it adds `MendocinoPowerManagement.kext` (Ryzen 5 7520U only).

## macOS Tahoe 26

The same laptop starts macOS Tahoe 26.7.5 from a second OpenCore folder. Next to what is listed above, macOS 26 takes:

| Where | What | Mark |
|---|---|---|
| `config.plist` > `Kernel` > `Patch` | The AMD kernel patches in their macOS 26 form; [fzmacinstall](https://github.com/RLuf/fzmacinstall) writes them | `[boot]` |
| `boot-args` | `-rmbgfxbeta`, which lets `RembrandtGfx.kext` load on macOS 26; the installer adds it | `[610M]` |
| `ACPI/SSDT-PNLF-FZ.aml` and the boot-arg `-rmbgopbl` | Brightness control of the internal panel; `install-610m.sh --brightness --apply` puts both in place | `[610M]` |
| `Kexts/SimpleHDA.kext`, after `AppleALC.kext`, with `DisableLinkeditJettison` on | Sound: macOS 26 has no `AppleHDA` | `[laptop]` |

The steps are in [macOS Tahoe 26](INSTALL.md#macos-tahoe-26) of the installation guide.

## Notes for another laptop

- **Every kext needs its entry** in `config.plist` > `Kernel` > `Add`, including each plug-in inside `PlugIns/`. The order matters: `Lilu.kext` comes first. `VoodooInput.kext` is inside two bundles and is loaded once, from `VoodooPS2Controller.kext`.
- **`SSDT-CPUR-FZ.aml` and `SSDT-I2CSTA-FZ.aml`** were made from the ACPI tables of this laptop. [fzmacinstall](https://github.com/RLuf/fzmacinstall) generates them from the tables of yours.
- **Touchpad:** `SSDT-I2CSTA-FZ.aml` works together with an ACPI patch in `config.plist` (`_STA` to `XSTA` in `\_SB.I2CA.TPDD`) and the boot-arg `-vi2c-force-polling`.
- **Wi-Fi:** the four Wi-Fi kexts work together, with Apple's `com.apple.iokit.IOSkywalkFamily` blocked in `config.plist` > `Kernel` > `Block`. `FzWiFi.kext` comes from [RLuf/Realtek-AirPort-Family](https://github.com/RLuf/Realtek-AirPort-Family), a fork of [xnoah222/Realtek-AirPort-Family](https://github.com/xnoah222/Realtek-AirPort-Family).
- **WhateverGreen and NootedRed** stay out: they compete with this driver for the GPU.

## Where to get a ready EFI

- [fzmacinstall](https://github.com/RLuf/fzmacinstall) builds an OpenCore EFI for your hardware.
- The [`v0041` release](https://github.com/RLuf/hackintosh-radeon-610m/releases/tag/v0041) carries the reference EFI of the Lenovo 82X5 (`EFI-referencia-IdeaPad-82X5-Ryzen5-7520U-OC-1.0.8.zip`), from before the graphics driver, Wi-Fi and Bluetooth. Its serial numbers are empty: generate yours for `iMacPro1,1` before the first boot.

---

Radeon 610M macOS port by **Roger Luft** ([@RLuf](https://github.com/RLuf)) · [GPL-2.0](../LICENSE) · credits and origins in [CREDITS.md](../CREDITS.md) · source: <https://github.com/RLuf/hackintosh-radeon-610m>
