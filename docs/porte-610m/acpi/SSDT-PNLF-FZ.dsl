/*
 * SPDX-License-Identifier: GPL-2.0-only
 * Part of the Radeon 610M macOS port: https://github.com/RLuf/hackintosh-radeon-610m
 *
 * Backlight device for the internal eDP panel (Lenovo IdeaPad 82X5, Radeon 610M).
 * IOGraphicsFamily builds an AppleBacklightDisplay (brightness slider) only when an
 * IORegistry entry named "backlight" exists; AppleBacklight.kext matches this device and
 * asks the framebuffer for the level ('bklt'). RembrandtGfx answers with -rmbgopbl.
 * The firmware tables of this notebook have no PNLF device; only macOS sees this one.
 * Based on src/acpi/SSDT-PNLF.dsl of the RembrandtGfx base project (GPL-2.0).
 */
DefinitionBlock ("", "SSDT", 2, "FZ", "PNLF", 0x00001000)
{
    Scope (\_SB)
    {
        Device (PNLF)
        {
            Name (_HID, EisaId ("APP0002"))
            Name (_CID, "backlight")
            Name (_UID, 0x10)
            Method (_STA, 0, NotSerialized)
            {
                If (_OSI ("Darwin"))
                {
                    Return (0x0B)
                }

                Return (Zero)
            }
        }
    }
}
