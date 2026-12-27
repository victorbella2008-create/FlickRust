# Flick

**Lightweight gameplay recording. Built for competitive gaming. Powered by Rust.**

![Version](https://img.shields.io/github/v/release/victorbella2008-create/FlickRust?include_prereleases&color=C8FF45)
![Platform](https://img.shields.io/badge/platform-Windows-blue)
![Language](https://img.shields.io/badge/language-Rust-orange)
![Downloads](https://img.shields.io/github/downloads/victorbella2008-create/FlickRust/total?color=C8FF45)

## About

Flick is a lightweight gameplay recording and instant replay application designed to minimise resource usage and prioritise gaming performance.

Built with Rust, Flick aims to provide a clean alternative to traditional recording software without unnecessary background processes or telemetry.

## Features

- Instant replay and custom clipping hotkeys.
- Hardware-accelerated recording.
- NVIDIA NVENC H.264 and HEVC support.
- Competitive, Balanced and Quality recording presets.
- Built-in clip gallery and video player.
- Video trimming.
- Background thumbnail generation and caching.
- Minimal in-game recording indicator.
- System tray integration.
- Automatic startup.
- Secure automatic updates using Ed25519 signatures.
- Custom native installer.
- No Electron.
- No telemetry.

## Performance

Flick is designed around three priorities:

- High in-game FPS.
- Low input latency.
- Minimal background resource consumption.

Competitive Mode reduces unnecessary background activity to prioritise gameplay.

Performance may vary depending on hardware, drivers and recording settings.

## Download

Download the latest version from the [GitHub Releases page](https://github.com/victorbella2008-create/FlickRust/releases).

| File | Description |
|---|---|
| Flick-Setup.exe | Recommended installer |
| Flick.exe | Portable executable |
| Flick.sig | Automatic update verification |

## System Requirements

- Windows 10 or Windows 11, 64-bit.
- Compatible graphics hardware and drivers.
- Microsoft Edge WebView2 Runtime.
- Sufficient storage for recordings.

## Building from Source

Install Rust and the required Windows development tools.

Clone the repository:

```bash
git clone https://github.com/victorbella2008-create/FlickRust.git
cd FlickRust
```

Build Flick:

```bash
cargo build --release
```

Official signed releases require the maintainer's private signing key, which is not publicly distributed.

## Privacy

Flick is designed to record and store clips locally without telemetry or unnecessary data collection.

## Development Status

Flick is actively being developed. Some features and performance optimisations are experimental.

Bug reports and feature suggestions are welcome through GitHub Issues.

## Credits and Licensing

The installer is adapted from RustCord.

Original third-party copyright and licence notices must be retained. Refer to the included licence files for applicable terms.

## Support

If you enjoy using Flick, consider starring the repository.

**Record more. Lose less.**

## Licensing

Original Flick code is licensed under the MIT License.

The RustCord-derived installer is licensed under the PolyForm Noncommercial License 1.0.0.

Third-party components retain their respective licences. All applicable copyright and licence notices must be preserved.
