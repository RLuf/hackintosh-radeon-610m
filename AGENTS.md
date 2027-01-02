<!-- SPDX-License-Identifier: GPL-2.0-only | Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | https://github.com/RLuf/hackintosh-radeon-610m -->
# AGENTS.md

Rules for AI agents working on this repository.

## The project

The Radeon 610M (Mendocino, `1002:1506`) port of RembrandtGfx for macOS Sequoia and macOS Tahoe. The driver is not kept as a source tree: it is the upstream RembrandtGfx at `87a01b5` plus the patch series in `docs/porte-610m/patches/`, applied with `git am` in order.

- A driver change is a new numbered patch at the end of the series (`00NN-short-subject.patch`, author Roger Luft). Never rewrite an existing patch.
- A change in behavior moves the kext log label (`kext patch 00NN` in `kern_start.cpp`); record the file-to-label mapping in `CHANGELOG.md`.
- `docs/porte-610m/setup/build-mac.sh docs/porte-610m/patches` builds the kext on macOS; the `Release` workflow builds it on `macos-15` for every pull request and runs `scripts/test-pci-identity.py`.
- `third_party/mendocino/` is HarveyYasuo's MendocinoPowerManagement, copied from his commit `5a4cae7`, with the changes made here listed in `third_party/mendocino/README.md`; the `Release` workflow builds it next to RembrandtGfx and `install-610m.sh --power` installs it. It is not part of the patch series and does not move the kext label.
- `installer/` (`install-610m.sh`, `check-610m.sh`, `after-restart.sh`, `radeon610m.py`, `gpus.json`, `SSDT-PNLF-FZ.aml`) runs on the user's macOS: it backs up the EFI before any write and asks for `YES`. `--apply` is the whole installation in one command; what the installer can find by itself (EFI partition, `VFCT` table, the person's home folder when run as root) it finds, and the check after the restart runs from the copy in `~/Radeon610M-backup/tool/` through the LaunchAgent `io.github.rluf.radeon610m.check`. When `python3` is missing it requests Apple's command line tools with `xcode-select --install` and waits; the license is accepted by the user in Apple's window, never by the script. `tools/test-installer-python.sh` tests that step. The installer writes only for a card marked `supported` in `installer/gpus.json`; a card, a PCI revision or a macOS build enters that file with its source (issue, patch or machine). `tools/test-installer-flow.sh` tests the whole flow and runs before any change to the installer is proposed.
- [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) holds the problems of the macOS installation itself and the problems of the picture with the driver running (freezes, gradients in bands); problems of the driver installer stay in `docs/INSTALL.md`, under Common problems. A new entry in the first also gets its row in the Hackintosh Troubleshooting table of `README.md`.
- `tests/` holds Hackintosh Video Tools as a `.dmg` (CC BY 4.0, not GPL-2.0). A new version changes the `.dmg`, `SHA256SUMS`, `tests/README.md` and the Tests section of both READMEs.
- [`docs/tree.md`](docs/tree.md) shows the OpenCore EFI folder of the reference machine. A kext, SSDT or OpenCore driver that enters or leaves that EFI changes the tree there.
- `docs/porte-610m/acpi/` holds the source of `installer/SSDT-PNLF-FZ.aml`, the backlight device that `install-610m.sh --brightness` installs with the boot-arg `-rmbgopbl`. A change in the `.dsl` is compiled again and changes the `.aml` and the SHA-256 in `docs/porte-610m/acpi/README.md`.
- On Darwin 25 or newer (macOS Tahoe) the installer adds the boot-arg `-rmbgfxbeta`; the macOS 26 part of the guide is the section macOS Tahoe 26 of `docs/INSTALL.md`.
- `.github/release-intro/vNNNN.md`, when it exists, is the opening text `tools/release-notes.sh` prints first in the notes of that release.
- [`docs/porte-610m/README.md`](docs/porte-610m/README.md) is the index of the port material; [`docs/porte-610m/patches/README.md`](docs/porte-610m/patches/README.md) lists every patch with the kext label measured after it. A new patch gets its row there.

## Git

- The repository was called `hackintosh-radeon-610m-sequoia` until 2026-12-29. The old address works only through GitHub's redirect, so no repository may be created with that name. Patches `0049` and `0053` keep the old address in their text, because the code of a published patch is not rewritten.
- Every relevant change updates `AGENTS.md`, `CHANGELOG.md` and `README.md`.
- This repository is the reference: it is what is built, released and tested. Before any change, read its history, its open issues and pull requests.
- Every release version has its own branch, `release/vNNNN` (the tag's number), kept as history, versioning and backup. Before any change, make sure the branch of the current release exists on GitHub and work on a branch for the next version. `main` changes only through a pull request.
- The repository is in English; `README.pt-BR.md` is the Brazilian Portuguese version of the main page and follows `README.md`. Every folder carries a `README.md` saying what it holds and how to use it; a new file gets its row there and starts with the license notice naming Roger Luft.
- Inconsistent information (a file, the changelog, a README) is corrected the moment it is found, and the correction is recorded in `CHANGELOG.md`.
- A release is finished only when all of this is done, in English and read back on GitHub:
  1. `README.md`: patch count, kext label, optional features, capabilities and the Hackintosh Troubleshooting table; `README.pt-BR.md` with the same changes.
  2. `docs/TROUBLESHOOTING.md`: every problem the release fixes, with the version that fixes it.
  3. `docs/INSTALL.md`: requirements, boot-args and measurements.
  4. `CHANGELOG.md`: the section of the version; `docs/porte-610m/patches/README.md`: the row of each new patch.
  5. The release notes, ending with the text of `RECOMMENDATION` in `.github/workflows/release.yml`.
  6. The issues the release concerns, answered with its link and the same closing text.
- A project that enters or leaves `CREDITS.md`, or a change of author or license, also changes `CITATION.cff` and `.zenodo.json`; Zenodo archives every release with the data of `.zenodo.json` and gives it a permanent DOI.
- Releases are tags `vNNNN` (e.g. `v0044`) created only by the maintainer. A release that changes only `third_party/`, the installer or the documentation keeps the kext log label.
