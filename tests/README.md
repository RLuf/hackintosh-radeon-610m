<!-- Copyright (C) 2026 Roger Luft <https://github.com/RLuf> | CC BY 4.0 (LICENSE.txt) | https://github.com/RLuf/hackintosh-radeon-610m-sequoia -->
# Tests: Hackintosh Video Tools

Hackintosh Video Tools checks graphics and video acceleration on macOS: 20 automatic tests that call the system and verify the answer, 12 checks by eye, stress loads, and live charts of memory, load, temperature and power. Run it after installing the Radeon 610M driver to see what works on your computer.

macOS 13 or newer, x86_64 (Intel and AMD) and Apple silicon.

![Checklist on the Radeon 610M: 20 passed, 0 failed](checklist-radeon610m.jpg)

Measured on the Lenovo IdeaPad 1 82X5 (Ryzen 5 7520U, macOS 15.8.5) with the driver `v0059` and the boot-args `-rmbvcn` and `-rmbsensors`: **20 of 20 tests pass**. The hardware video tests need `-rmbvcn`; see [Optional features](../docs/INSTALL.md#optional-features).

## Files

| File | What it is |
|---|---|
| [`HackintoshVideoTools-0.1.3.dmg`](HackintoshVideoTools-0.1.3.dmg) | the app, version 0.1.3 |
| [`SHA256SUMS`](SHA256SUMS) | checksum of the `.dmg` |
| [`CHECKLIST.txt`](CHECKLIST.txt) | the same checklist to print and fill in by hand |
| [`checklist-radeon610m.jpg`](checklist-radeon610m.jpg) | the checklist on the Radeon 610M |
| [`LICENSE.txt`](LICENSE.txt) | license of this folder, CC BY 4.0 |

## Install and run

1. [Download the `.dmg`](https://github.com/RLuf/hackintosh-radeon-610m-sequoia/raw/main/tests/HackintoshVideoTools-0.1.3.dmg). To check it, run `shasum -a 256 HackintoshVideoTools-0.1.3.dmg` and compare with:

   ```
   73fba2e755a1bfae9f0248594963b5928dd89bcf577efc37aa033cc7f561dc8a
   ```

2. Open the `.dmg` and drag the app onto Applications.
3. Open the app. It is signed ad hoc, without an Apple developer certificate, so macOS refuses it the first time. Open System Settings > Privacy & Security and press "Open Anyway", or run in Terminal:

   ```bash
   xattr -dr com.apple.quarantine "/Applications/Hackintosh Video Tools.app"
   ```

4. Press "Run all tests".

The app changes nothing on the system. It reads, draws off screen, opens one test window for five seconds, and writes only inside `~/Documents/HackintoshVideoTools`.

## Tests

Each test calls the system and verifies what comes back. Each one runs in its own process, so a crash or a hang inside a driver ends that process and becomes the result of the test.

| Test | Call | Verification |
|---|---|---|
| Graphics driver attached | I/O Registry, `IOAccelerator`, `IOPCIDevice` | an accelerator is attached and declares `MetalPluginName` |
| GPU performance counters | `PerformanceStatistics` of the accelerator | utilisation or memory counter present |
| Displays driven by Metal | `CGDirectDisplayCopyCurrentMetalDevice`, `CGDisplayUsesOpenGLAcceleration` | every active display has a Metal device |
| Frames presented on screen | `MTKView` in a window, `addPresentedHandler` | frames with a presented time from the window server, rate against the screen refresh |
| Metal devices | `MTLCopyAllDevices`, `supportsFamily` | default device exists; families, limits and memory budget listed |
| Metal render | shader compiled from source, off-screen draw, `getBytes` | five pixels equal to the expected colour |
| Metal compute | compute kernel over 1,048,576 integers | every value equal to the CPU result |
| Metal benchmark | 90 frames of a 48-iteration fragment shader at 1920x1080 | frames per second, median and p99 frame time |
| Metal Performance Shaders | `MPSImageGaussianBlur` | the edge of a black and white picture comes back blurred |
| MetalFX | `MTLFXSpatialScaler` 640x360 to 1280x720 | output picture keeps the input colour |
| Core Image | `CIContext(mtlDevice:)`, Gaussian blur at 3840x2160 | blurred checkerboard read back, time per render |
| SceneKit | `SCNRenderer(device:)` snapshot | red sphere on black background |
| Hardware decode support | `VTIsHardwareDecodeSupported` for H.264, HEVC, VP9, AV1, JPEG, ProRes | H.264 and HEVC supported |
| Encoder list | `VTCopyVideoEncoderList` | hardware encoders counted |
| H.264 and HEVC hardware encode | `VTCompressionSession` with hardware required, 120 frames 1920x1080 | all frames returned, `UsingHardwareAcceleratedVideoEncoder`, frames per second, software encoder measured beside it |
| H.264 and HEVC hardware decode | `VTDecompressionSession` with hardware required, 90 frames | all frames decoded, `UsingHardwareAcceleratedVideoDecoder`, frames per second, software decoder measured beside it |
| OpenGL | accelerated CGL 3.2 context, framebuffer, `glReadPixels` | pixel equal to the clear colour, renderer name |
| OpenCL | kernel built by the GPU driver over 65,536 integers | every value equal to the CPU result |

## Stress

Four loads, alone or together, from 30 seconds to 1 hour, in a separate process:

- **GPU render**: a fragment shader with 32, 96 or 256 iterations per pixel at 1080p, 1440p or 4K, frame after frame.
- **GPU compute**: a kernel over 4,194,304 floats, run after run.
- **GPU memory**: 64 MiB textures written by the GPU until the chosen size (512 MB to 8 GB), then random pixels read back and compared for as long as the stress runs.
- **Video encode**: H.264 1920x1080 through the hardware encoder; where there is none, through the software encoder, and the report says which.

Errors from command buffers, encoder callbacks and content checks are counted and listed.

## Consumption

Sampled once per second and charted live; saved as `samples.csv`:

- memory: system used, swap, footprint of the stress process, bytes allocated through Metal, memory in use reported by the driver;
- CPU load: all cores, each logical CPU, and the 1, 5 and 15 minute load averages;
- GPU utilisation from the driver counter (`PerformanceStatistics` of the IOAccelerator), and the GPU time of the stress commands as Metal reports it (`gpuStartTime` and `gpuEndTime` of each command buffer);
- GPU memory in use and free, GPU temperature, clock and power from the driver counters; with the Radeon 610M driver and the boot-arg `-rmbsensors`, temperature and clock come from its `RMBSensors` dictionary;
- CPU and GPU temperature and system power from SMC keys, on machines whose SMC publishes them;
- frames per second of render and encode, compute runs per second;
- power in watts from the battery: voltage times current while on battery, and the system-load telemetry on machines that publish it;
- thermal state.

Every reading names its source. A sensor the machine does not publish, or a driver counter that reads 0 because the driver does not fill it, is shown as "not published" with the reason, never as a number.

## Terminal

```bash
"/Applications/Hackintosh Video Tools.app/Contents/MacOS/HackintoshVideoTools" --cli --stress 60
"/Applications/Hackintosh Video Tools.app/Contents/MacOS/HackintoshVideoTools" --monitor 30
"/Applications/Hackintosh Video Tools.app/Contents/MacOS/HackintoshVideoTools" --inventory
"/Applications/Hackintosh Video Tools.app/Contents/MacOS/HackintoshVideoTools" --help
```

## Report

"Save report" writes `report.md`, `report.json` and `samples.csv` to `~/Documents/HackintoshVideoTools`. The terminal mode writes the same report. Attach it when you open an [issue](https://github.com/RLuf/hackintosh-radeon-610m-sequoia/issues) about the driver.

## License

Copyright (C) 2026 Roger Luft. This folder is under [Creative Commons Attribution 4.0 International](LICENSE.txt) (CC BY 4.0); the driver and the rest of the repository keep the [GPL-2.0](../LICENSE). The app also has its own page: [RLuf/hackintosh-video-tools](https://github.com/RLuf/hackintosh-video-tools).
