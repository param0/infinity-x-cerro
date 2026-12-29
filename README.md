<a href="https://param0.github.io/infinity-x-cerro/?lang=en"><img src="assets/banner.jpg" width="100%" alt="Project Infinity X 17 for nubia Z60 Ultra"></a>

# Project Infinity X 17 for nubia Z60 Ultra

Unofficial Project Infinity X v4.3 (Android 17, 2026-12-01 security patch, GApps included) for nubia Z60 Ultra (NX721J / cerro) with 13 device-tested tree fixes and a browser-based auto-installer.

**[Download release](../../releases/latest)** &nbsp;·&nbsp; **[Flash right from the browser](https://param0.github.io/infinity-x-cerro/flash/)** &nbsp;·&nbsp; **[Try the installer in your browser](https://param0.github.io/infinity-x-cerro/?lang=en#install)** &nbsp;·&nbsp; [Project page](https://param0.github.io/infinity-x-cerro/?lang=en) &nbsp;·&nbsp; [По-русски](README.ru.md)

## What works

<a href="https://param0.github.io/infinity-x-cerro/?lang=en#works"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/status-en-dark.svg"><img src="assets/status-en-light.svg" width="100%" alt="Project Infinity X 17 for nubia Z60 Ultra"></picture></a>

A blue tile works, an outlined one works partly, a grey one is not supported yet. On the [project page](https://param0.github.io/infinity-x-cerro/?lang=en#works) the tiles are clickable; the same details are listed below:

<details>
<summary><b>Detailed feature list</b></summary>
<br>

- **Android 17**. Android 17 (SDK 37), 2026-12-01 security patch, GApps pre-installed.
- **120 Hz OLED**. Smooth refresh switching, boosted peak brightness, fast UDFPS and calibrated UDC cutout.
- **Dolby Atmos**. Working Dolby Atmos, stereo speakers and restored LHDC Bluetooth codec.
- **Cameras**. All lenses and hardware video codecs with codec2 ABI 288 fix.
- **Wi-Fi 7, 5G, BT**. Wi-Fi 7, 5G/LTE, VoLTE, Bluetooth and fixed NFC.
- **Material 3 UI**. Updated MD3 Dialer/Messages/Updater, NubiaParts, App Lock and navigation gestures.
- **A/B OTA**. Updating 4.2 → 4.3 flashes to the inactive slot without wiping apps or files.
- **Reproducible**. Full build-infinity-cerro.sh script with all 13 documented fixes.

</details>

## Browser-based auto-installer (Windows / Linux / macOS)

There are two ways, both verify the checksum:

- **[From the browser](https://param0.github.io/infinity-x-cerro/flash/)**: Chrome, Edge or Opera, no programs to install. Put the phone into ADB Sideload and pick the `part-*` files or an already joined archive. The browser itself downloads the files with the buttons on the page.
- **The auto-installer on a computer** below: downloads the release, `adb` and `fastboot` and joins the parts. Your own files work too.

No more manually joining part-00/part-01 or running sha256sum: the browser installer downloads all parts, joins and verifies the archive, and runs adb sideload for you.

1. Download the [repository archive](https://github.com/param0/infinity-x-cerro/archive/refs/heads/main.zip) and unpack all of it.
2. Run `install.cmd` on Windows (downloads Python and `adb`/`fastboot` automatically if missing), `./install.sh` on Linux, or `install.command` on macOS.
3. A step-by-step wizard opens in your browser: it detects the phone, downloads and verifies the latest GitHub release automatically, and runs the installation safely.

1. **Prepare the phone.** Unlock the bootloader. Back up important data if switching from another ROM.
2. **Run the auto-installer.** Unpack the archive and run <code>install.cmd</code> (Windows), <code>./install.sh</code> (Linux) or <code>install.command</code> (macOS).
3. **Let sideload finish.** The installer downloads <code>part-00</code> & <code>part-01</code>, joins them, checks SHA-256 and sideloads the ROM.

<details>
<summary><b>Command-line mode (without a browser)</b></summary>
<br>

```sh
./install.sh --console
```

Run `./install.sh --help` for all options.

</details>

<details>
<summary><b>Build from source & CLI flashing</b></summary>
<br>

Build from source:

```bash
bash build-infinity-cerro.sh
```

CLI flashing without a browser: `bash flash-ota.sh` (or `./install.sh --console`). All 13 device fixes live in `build-infinity-cerro.sh` and `patches/`.

</details>

## Questions

<details>
<summary><b>Do I need Format Data when updating from 4.2 to 4.3?</b></summary>
<br>

No! It is a full A/B OTA package — updating from Infinity X preserves data. Format Data is only needed when coming from another ROM.

</details>

<details>
<summary><b>Why is the release split into part-00 and part-01?</b></summary>
<br>

Because of GitHub's 2 GB per-file limit. The auto-installer downloads, joins and verifies them automatically.

</details>

<details>
<summary><b>How do I build it from source?</b></summary>
<br>

Run <code>bash build-infinity-cerro.sh</code> (requires ~280 GB from scratch or ~60 GB for incremental rebuilds).

</details>

---

Other nubia Z60 Ultra (`cerro`) projects: [Windows 11](https://github.com/param0/Nubia-Z60-Ultra-Windows) · [Arch Linux ARM](https://github.com/param0/Nubia-Z60-Ultra-ArchLinuxARM) · [UEFI Boot Menu](https://github.com/param0/Nubia-Z60-Ultra-UEFI) · [uwuAOSP 17](https://github.com/param0/uwuaosp-cerro) · [AERA Recovery](https://github.com/param0/aera-cerro-build)
