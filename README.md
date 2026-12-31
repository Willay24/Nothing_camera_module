# NTCamera for Nothing Phone (1)

A Magisk/KernelSU module that brings Nothing's camera app to the Nothing Phone (1) (Spacewar).

## Features

**Camera app** (based on NTCamera 13.0.01.44.55):
- Finalizes preview outputs one at a time, for Android 17
- Shares one input `ImageWriter` between helpers
- Lets portrait mode tolerate missing module info
- Uses the beauty library (`libbeautyShot.so`) from 12.0.01.81
- Drives the video dot and fill light through the `aw210xx` LED nodes

**Known limitations:**
- Front camera 60 fps is limited to 30 fps
- The filter signer button does nothing
- Raw super resolution is skipped if its library is missing

## Project structure

- [`module/`](module/) — Magisk/KernelSU module payload. The release zip is built from here.
- [`.github/workflows/build-module.yml`](.github/workflows/build-module.yml) — builds and checks the flashable zip, and publishes releases.

The ROM integration source is in [proprietary_vendor_nothing_camera](https://github.com/Willay24/proprietary_vendor_nothing_camera).

## Credits & Attribution

- **Camera app and libraries:** property of their respective owners, including Nothing and ArcSoft. This is an unofficial port.
- **Author:** Willay24

## Requirements

- Nothing Phone (1) (Spacewar), rooted with Magisk, KernelSU or APatch

## Installation

1. Download the zip from the [Releases](../../releases/latest) page.
2. Flash it in the **Magisk app** or your **KernelSU / APatch** manager.
3. Reboot.
4. Clear Camera app data.

> To uninstall, remove the module in your root manager and reboot.
