<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
# docs/porte-610m/acpi/ — ACPI source of the port

| File | What it is |
|---|---|
| `SSDT-PNLF-FZ.dsl` | Source of the backlight device (`PNLF`, `_HID` `APP0002`, `_CID` `backlight`) for the internal panel. The firmware tables of the Lenovo IdeaPad 1 82X5 have no such device; with it, macOS builds the brightness control of the panel and asks the driver for the level. Only macOS sees the device (`_OSI("Darwin")`). |

The compiled table is [`../../../installer/SSDT-PNLF-FZ.aml`](../../../installer/SSDT-PNLF-FZ.aml) (111 bytes, SHA-256 `bad26810c38fb51a57fe71d97ae9633d6ed977b05ee78604b32372bf642f4ea6`). It goes in the release package with the installer, and `install-610m.sh --brightness --apply` copies it to `EFI/OC/ACPI`, adds it to `ACPI` > `Add` and adds the boot-arg `-rmbgopbl` (patch `0063`).

To compile it again: `iasl SSDT-PNLF-FZ.dsl`.

How to turn the brightness control on: [Panel brightness](../../INSTALL.md#panel-brightness).
