<div align="center">

<img src="assets/infinity-x-logo.png" width="96" height="96" alt="Project Infinity X Logo"/>

# Project Infinity X 17 · nubia Z60 Ultra

**Unofficial Project Infinity X v4.3 (Android 17) build for the nubia Z60 Ultra (`NX721J` / `cerro`).**

Reproducible build script, 13 hardware-verified tree fixes, ready diffs, and full OTA releases.

![Version](https://img.shields.io/badge/Infinity%20X-v4.3-0EA5E9?style=flat-square)
![Android](https://img.shields.io/badge/Android-17%20(SDK%2037)-283852?style=flat-square)
![Security Patch](https://img.shields.io/badge/Security%20Patch-2026--12--01-191D24?style=flat-square)
![Device](https://img.shields.io/badge/Device-nubia%20Z60%20Ultra%20(cerro)-283852?style=flat-square)
![Variant](https://img.shields.io/badge/Variant-GAPPS%20%C2%B7%20UNOFFICIAL-191D24?style=flat-square)

[Русский](README.md) · **English**

[Download Release](../../releases/latest) · [What's New in 4.3](#whats-new-in-v43) · [Installation](#installation) · [What Was Fixed](#what-was-fixed) · [Building](#building-from-source)

</div>

---

> [!WARNING]
> This build is **unofficial** and is not supported by the Project Infinity X team. Back up important data before flashing; whoever flashes it owns the consequences.

### Current Release Summary

| Field | Value |
| :--- | :--- |
| **Version** | `Project_Infinity-X-4.3-cerro-10.12.2026` |
| **Android** | 17 (`CP2A.260605.016`), SDK 37 |
| **Security Patch** | `2026-12-01` (December 2026) |
| **Variant** | `GAPPS` · `UNOFFICIAL` · `userdebug` |
| **Device Trees** | `nukisystems` + `Evolution-X-Devices` (`cnb` branch) |
| **Maintainer** | `sasha_paramonov` |

---

## What's New in v4.3

### Project Infinity X 4.3 (Upstream)

- **Core & Security:**
  - Updated to **Project Infinity X v4.3** with the **December 2026 Android Security Patch (`2026-12-01`)**.
  - Restored **LHDC Bluetooth codec** support for compatible devices.
  - Tapping the shade header date now opens Calendar directly.
  - Fixed NFC tile state for secondary users.
  - Fixed the pink-screen rendering bug in certain games (including *Free Fire Max*) and improved game compatibility.
- **UI & Apps:**
  - Modernized Dialer, Messaging, and System Updater to **Material Compose (MD3)** with updated contact and conversation icons.
  - Added caller screen options for contact avatar style and contact name label position.
  - Redesigned Weather app UI with **Air Quality Index (AQI)** support.
  - Increased maximum screen brightness headroom.
- **Performance, Display & Battery:**
  - Improved refresh rate handling for smoother transitions and better idle battery life.
  - Smoothened screen-off UDFPS (under-display fingerprint) animations and improved unlock speed.
  - Prevented active media/music players from being aggressively killed during standby.
- **App Lock, Gestures & Screen Recording:**
  - Fixed App Lock timeout settings and added the ability to lock the **Settings** app.
  - Fixed notification flickering on PIN/password unlock screens.
  - Expanded navigation gestures (three-finger swipe, shake, quick tap) plus custom app launch bindings.
  - Added an option to disable the 3-second countdown in screen recording; fixed stale UI elements after partial screenshots, status bar brightness control glitches, and sticky notification blur on the home screen.

### Build & Tooling Improvements

- **Incremental-friendly [`build-infinity-cerro.sh`](build-infinity-cerro.sh):**
  - Smart free-space check (`60 GB` when `.repo` and `out/` are already present instead of requiring `280 GB` from scratch).
  - Automatically resets tracked script edits before `repo sync` and reapplies them idempotently afterward.
  - Automatic `m installclean` (`INSTALLCLEAN=auto`) on version bumps (`4.2 → 4.3`) so removed packages (such as `AppLocker`, dropped from the 4.3 manifest) never linger while keeping Soong/Ninja and `ccache` intact.
- **Added [`flash-ota.sh`](flash-ota.sh):** one-command Linux/macOS helper that rejoins split parts, verifies `SHA256SUMS`, and runs `adb sideload`.
- All 13 device/system fixes (codec2 ABI `288`, Dolby Atmos, UDC black dot, centred clock, SystemUI retry, SELinux/Treble, etc.) verified on v4.3.

---

## Installation

> [!TIP]
> **Upgrading from Project Infinity X 4.2 → 4.3?** No wipe needed — this is a full A/B OTA carrying `payload.bin`. It flashes to the inactive slot and leaves `/data` (apps, settings, files) untouched.

### Before you start

- Unlocked bootloader.
- A recovery that can `adb sideload` a full OTA package (this build's own `recovery.img`, OrangeFox, or TWRP for `cerro`).
- `adb` and `fastboot` on your computer (Google's `platform-tools`).

You only need to wipe `/data` if coming from a **different** ROM (not Infinity X), or if the system misbehaves after a dirty install — see [Dirty flashing](#dirty-flashing-what-to-expect).

### Quick Install (Linux / macOS)

Download both package parts (`.part-00`, `.part-01`) and `SHA256SUMS` from the [latest release](../../releases/latest) into the same folder, then run:

```bash
bash flash-ota.sh
```

The script rejoins the parts, checks `SHA256SUMS`, asks for confirmation, reboots into `sideload-auto-reboot`, and flashes the OTA. To only rejoin and verify without flashing: `bash flash-ota.sh --rejoin-only`.

### Manual: Step 1 — Download and rejoin

The package is split in two because GitHub refuses files larger than 2 GiB. Download **both** parts and `SHA256SUMS` from the [release](../../releases/latest) into the same directory.

**Linux / macOS:**

```bash
cat Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-* \
  > Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
sha256sum -c SHA256SUMS
```

**Windows (PowerShell):**

```powershell
cmd /c copy /b Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-00 ^
  + Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-01 ^
  Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
Get-FileHash Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip -Algorithm SHA256
```

Expected `SHA-256` of the rejoined archive:

```text
7cc676440914d3d7f5d0feeb00fce6fed33af70b671152a7d6789d91dc9fe5ad
```

> [!NOTE]
> Checking the sum is not a formality: `adb sideload` on a truncated archive fails with `E: footer is wrong` or dies at 47%.

### Manual: Step 2 — Flash

```bash
adb reboot sideload-auto-reboot
adb sideload Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
```

- The `-auto-reboot` suffix enters sideload mode directly and reboots automatically when done. If the phone drops into the recovery menu instead, pick **Apply update → Apply from ADB** and repeat `adb sideload`.
- Installation takes **3–6 minutes**. Pausing at **47%** in `adb` is normal while `payload.bin` is unpacked.
- First boot takes **3–7 minutes** while apps are optimised.

<details>
<summary><b>Root (KernelSU / Magisk), stock Recovery, and A/B Rollback</b></summary>

#### If you want root

The OTA rewrites `init_boot` in the target slot, so any KernelSU / ReSuKiSU / Magisk patch is lost on update — that is expected.

Order matters: flash the OTA **first**, boot, confirm things work, and **only then** patch the `init_boot.img` **from this same build** (attached to the release):

```bash
adb reboot bootloader
fastboot flash init_boot init_boot_patched.img
fastboot reboot
```

> Patching an `init_boot.img` from a different build causes a boot loop.

#### Stock Recovery

The release includes `recovery.img` from this same build — useful if your current recovery cannot `adb sideload` or you want the stock recovery back after OrangeFox / TWRP:

```bash
adb reboot bootloader
fastboot flash recovery recovery.img
fastboot reboot recovery
```

The partition is slot-suffixed: check the active slot with `adb shell getprop ro.boot.slot_suffix` and specify `recovery_a` or `recovery_b` explicitly if needed.

#### Rolling back

The device is A/B: the previous system stays in the other slot until you flash something else. From fastboot:

```bash
fastboot --set-active=other
fastboot reboot
```

</details>

---

## Feature Status

| Component | Status | Notes |
| :--- | :---: | :--- |
| Calls, SIM, 4G/5G, Wi-Fi, Bluetooth (incl. LHDC), NFC | Working | — |
| Cameras & under-display front camera (UDC) | Working | Black UDC dot implemented from scratch |
| Under-display fingerprint (UDFPS) | Working | Smoother screen-off animation in v4.3 |
| Audio & Dolby Atmos | Working | Fixed sepolicy, VINTF manifest & compat matrix |
| Gesture navigation, sensors, GApps / Play services | Working | — |
| Play certification | Manual | Standard custom ROM step: register at `google.com/android/uncertified` |
| ViPER4Android | Unavailable | Native side requires unpublished `libviperaidl`; dead config ref removed |

---

## What Was Fixed

The device tree existed, but it would not build against Android 17 and did not work once it did. Every fix below was found on the running device — from logs, a disassembler, window dumps, and screenshots. The first five are required just to build; the rest fix runtime behaviour:

| # | Symptom | Fix |
| :---: | :--- | :--- |
| 1 | Tree hard-requires `NubiaParts`, absent from every manifest | project added to the local manifest |
| 2 | codec2 blobs allocate 272 bytes for a 288-byte class → heap corruption | patched the `movz` immediate in three blobs |
| 3 | New public SELinux types without a compat mapping → build fails | added `202504.ignore.cil` |
| 4 | Treble labelling on A17: app domain declared in vendor policy | domain moved to platform policy |
| 5 | No `infinity_cerro` product | generated from `lineage_cerro` |
| 6 | SystemUI died in a loop creating the navigation bar | bounded retry instead of a fatal exception |
| 7 | Status bar clock would not centre, icons drawn over it | clock moved to its own container |
| 8 | "About phone" fields empty | properties moved to `product.prop` |
| 9 | Dolby Atmos never started | sepolicy + VINTF manifest + compatibility matrix |
| 10 | No black dot over the under-display front camera | implemented from scratch in `NubiaPartsHelper` |
| 11 | `nubia_parts` could not reach the Trust service | sepolicy rule added |
| 12 | Wi-Fi location subsystem logging at debug level around the clock | lowered to warnings |
| 13 | Audio config referencing a non-existent ViPER library | reference removed |

<details>
<summary><b>In detail: why each fix is what it is</b></summary>

### 1. NubiaParts is a hard dependency

`device/nubia/sm8650-common/common.mk:409` pulls the app in with a hard `inherit-product`, not `inherit-product-if-exists`. Neither the Project Infinity X nor the Evolution X manifest contains that project, and the tree's own `lineage.dependencies` does not mention it either. Without it `lunch` dies on `packages/apps/NubiaParts/config.mk does not exist`.

We take `Evolution-X-Devices/packages_apps_NubiaParts` branch `cnb`: nukisystems has no Android 17 branch at all.

### 2. codec2 ABI: 272 → 288 bytes

The tree ships a tripwire its maintainer left — `c2_store_abi_check` with `static_assert(sizeof(ComponentStore) == 272)`. On Android 17 the class grew to **288**.

Bumping the number in the assertion was not an option. The QTI blobs call `operator new` with the size baked in at their own build time, and `ComponentStore` inherits `RefBase` virtually, so the reference counter sits at the tail of the object. With a larger class, writing to it lands past the end of the allocation: that is heap corruption inside the codec2 service — broken video and recording crashes — not an honest build error.

The real size was obtained from the compiler without building: take the ready clang command from `out/siso_failed_commands.sh`, feed it a probe with an undefined template — `ShowSize<sizeof(T)> x;` — and clang prints the number in the error text.

What gets patched is the `movz w0` immediate before `bl operator new`:

```text
mov w0, #264 = 00 21 80 52   (stock)
mov w0, #272 = 00 22 80 52   (the tree's own Android 16 patch)
mov w0, #288 = 00 24 80 52   (what A17 needs)
```

In three files: `vendor.qti.media.c2@1.0-service`, `vendor.qti.media.c2audio@1.0-service`, and — found separately — in `vendor.dolby.media.c2@1.0-service` from the Dolby tree, which still carried the stock 264. The same number is updated in `extract-files.py` so that re-extracting blobs from the phone produces the correct patch.

Do not confuse this with the `280` in `c2.dolby.store.so`: that is the size of their own `DolbyC2Store` class, visible from the constructor called right after the allocation. Leave it alone.

### 3. SELinux compat mapping

NubiaParts declares its own public types `sysfs_fan` and `sysfs_gamekey`. Every new public type must appear in the compat mapping of the newest API level, or `treble_sepolicy_tests` treats it as a vendor-policy compatibility break.

The tree only has `private/compat/202404/202404.ignore.cil`, for Android 16. On Android 17 `PlatformSepolicyVersion = 202604`, the newest compat level is **202504**, and there was no file for it.

### 4. Treble labelling

From `BOARD_API_LEVEL >= 202604` a new test is enforced: platform apps must carry a `coredomain` type, and `coredomain` may not be declared in vendor policy. The NubiaParts apps install to `system_ext/priv-app`, so they are platform apps, yet the tree declares the `nubia_parts` domain in `sepolicy/vendor`.

Laid out the way AOSP does it for `system_app`: type in `public`, attributes and rules in `private`, and only the vendor-type access left in `vendor` — vendor policy can see platform public types and nothing else.

The `sysfs_leds:file` rule went away with it: a `coredomain` may not touch those (a neverallow in `coredomain.te`, with only init, apexd, ueventd, vold and system_app excepted). It was not needed anyway — the actual nodes are relabelled to `sysfs_fan` and `sysfs_gamekey` in `genfs_contexts`.

### 6. SystemUI died creating the navigation bar

78 records in dropbox within one second, 125 crashes in a single boot log:

```text
BadTokenException: Unable to add window -- another window of type 2019
                   already exists           (2019 = TYPE_NAVIGATION_BAR)
  at NavigationBar.onInit
  at NavigationBarControllerImpl.createNavigationBar
  at CommandQueueInitializer.start
```

The exception propagated, took down `KeyguardService` and with it the whole of SystemUI; that restarted, hit the same foreign window and died again. Hence the slow boot with a broken shell — the white system power menu is drawn by `system_server` while SystemUI is dead — and the death on every navigation settings change.

The window belongs to **the launcher**: on a phone in gesture mode Launcher3 always creates a `Taskbar` window of type `TYPE_NAVIGATION_BAR`. That is by design, and SystemUI is supposed to yield, handing its duties to `TaskbarDelegate`.

Two changes: a guard against creating a second bar for the same display and, more importantly, a bounded retry in place of the fatal exception. The foreign window goes away as soon as its owner leaves.

> **A trap worth naming.** Do **not** disable `com.android.wm.shell.enable_taskbar_on_phones`, tempting as it looks. That flag *is* the handover. Disable it and SystemUI will try to create its own window, leaving you with no navigation at all.

### 7. Centred status bar clock

Choosing the centre position pinned the clock to the left edge, with notification icons drawn over the digits.

`@id/clock_center` lived inside `@id/centered_area` — a horizontal `LinearLayout` with `gravity="center"` — while `StatusBarRoot.kt` adds a `MATCH_PARENT`-wide `ComposeView` for popup chips to that same container. A full-width child eats all the free space, so there is nothing left for `gravity` to distribute.

The clock moved to its own `@id/clock_center_area`; `centered_area` stays in place, empty, because both `StatusBarRoot.kt` (via `requireViewById`) and `PhoneStatusBarView` still need it.

### 8. "About phone" properties

Two attempts failed before one worked.

Via `vendor.prop` — impossible: properties on the vendor partition are set by init in the `vendor_init` context, which may not set the `default_prop` type, so they silently stay empty:

```text
avc: denied { set } for property=ro.product.marketname
     scontext=u:r:vendor_init:s0 tcontext=u:object_r:default_prop:s0
```

Via `PRODUCT_PRODUCT_PROPERTIES` — also no: that is a make list, split on whitespace, so values were truncated to their first word (`nubia` instead of `nubia Z60 Ultra`).

A `product.prop` file works: its lines land in `product/etc/build.prop` verbatim.

### 9. Dolby Atmos

Three layers, and all three were missing.

**sepolicy.** The `dms-hal-2-0` service crashed every 5 seconds on denials against `vendor_audio_prop`, a type from QTI policy that the Dolby tree knows nothing about. One `set_prop` closes it.

**A VINTF declaration.** The service then exited with status 1, silently:

```text
hwservicemanager: getTransport: Cannot find entry
  vendor.dolby.hardware.dms@2.0::IDms/default
  in either framework or device VINTF manifest
```

The manifest goes exactly where the device tree already looks — `BoardConfigCommon.mk` contains `-include hardware/dolby/configs/vintf/config.mk`, and branch `cnb` has no such directory. `PRODUCT_COPY_FILES` is not an option: the build answers "VINTF metadata found in PRODUCT_COPY_FILES".

**A compatibility matrix.** The manifest alone is not enough — `check_vintf` requires the HAL to be allowed in a matrix, or the build fails with "instances are in the device manifest but not specified in framework compatibility matrix".

The side effect of fixing this shows up in battery use: while the service was failing, init set `sys.init.updatable_crashing=1` and ran `flags_health_check` every 5 seconds, and the Dolby app crashed along with it — thousands of crashes accumulated in the log.

Branch `cnb` rather than `cnb-aidl` is not a matter of taste: the device manifest declares HIDL audio (`android.hardware.audio.effect @7.0::IEffectsFactory`), and the library names in `audio_effects.xml` — `libswdap.so`, `libdlbvol.so`, `libswgamedap.so` — are exactly the `cnb` ones; `cnb-aidl` names them differently.

### 10. Black dot over the under-display camera

On cerro the front camera sits under the panel. While pixels above it are lit, the sensor shoots through them, so stock turns that patch off while the front camera is in use.

The tree had a **stub** for this: `CameraHelper` detected the front camera in `onCameraAvailable`/`onCameraUnavailable` and both branches were empty — and nothing ever sent the broadcast that would register the callback in the first place.

Implemented in `NubiaPartsHelper`: an `Application` with `android:persistent` and a system overlay window holding a black oval. Three non-obvious details:

- the window calls `setTrustedOverlay()`, or the dot comes out semi-transparent — `TYPE_SYSTEM_OVERLAY` counts as `isSystemAlertWindowType()`, and `DisplayPolicy` force-clamps alpha to `mMaximumObscuringOpacityForTouch` (0.8) for an untrusted window carrying `FLAG_NOT_TOUCHABLE`. Holding `INTERNAL_SYSTEM_WINDOW` is not enough;
- one function decides visibility, not the display-change handler: otherwise a refresh-rate switch mid-fade-out restored the dot to full opacity and it stayed forever — exactly what happened while recording video messages;
- screen rotation is mapped to whichever edge the camera physically ended up on.

The default geometry was tuned on the device: 72 × 71 px, offset 3 right and 18 down, a soft 260 ms scale animation. All of it is adjustable live, with no rebuild:

```bash
adb shell settings put secure udc_dot_offset_y 20
adb shell settings put secure udc_dot_anim_ms 350
adb shell settings put secure udc_dot_enabled 0
```

### 12. Wi-Fi location debug logging

`lowi.conf` arrives from stock with `LOWI_LOG_LEVEL = 4`, which is `EL_DEBUG` by the file's own legend. In a release build the subsystem writes a debug stream around the clock: 2624 lines in a single log window, i.e. CPU time and logd writes for nothing. Set to 2 — warnings and errors still come through.

For contrast: `DEBUG_LEVEL` in `gps.conf` is already at its minimum, so there is nothing to turn down there, and the wlan driver ships no logging config in the blobs, so we did not guess.

</details>

---

## Dirty flashing: what to expect

If you install this over **another** Android 17 ROM without a wipe, some of the "bugs" will not be ours — `/data` holds settings the new system reads differently:

| Symptom | Cause | Fix without reflashing |
| :--- | :--- | :--- |
| No navigation bar and no back gesture at all | `force_show_navbar` = 0 from the previous ROM | `adb shell content insert --uri content://lineagesettings/system --bind name:s:force_show_navbar --bind value:s:1`, then reboot |
| Back gesture gone, everything else fine | taskbar enabled | turn the taskbar off in navigation settings |
| An app crashing every ten seconds | leftover of the previous ROM in `/data/app` | uninstall it |
| Odd theme, wrong icons | `theme_customization_overlay_packages` points at overlays that do not exist here | clear the value |

`force_show_navbar` is read by `DisplayPolicy.updateSettings()` and the value lives in `/data` — restarting SystemUI is not enough, you need a reboot.

---

## Trees and revisions

The revisions release **v4.3** was built from:

| Project | Path | Branch | Commit |
| :--- | :--- | :---: | :---: |
| [`manifest`](https://github.com/ProjectInfinity-X/manifest) | `.repo/manifests` | [`17`](https://github.com/ProjectInfinity-X/manifest/tree/17) | [`c42471d`](https://github.com/ProjectInfinity-X/manifest/commit/c42471d) |
| [`android_device_nubia_cerro`](https://github.com/nukisystems/android_device_nubia_cerro) | `device/nubia/cerro` | [`cnb`](https://github.com/nukisystems/android_device_nubia_cerro/tree/cnb) | [`a6f0c88`](https://github.com/nukisystems/android_device_nubia_cerro/commit/a6f0c88) |
| [`android_device_nubia_sm8650-common`](https://github.com/nukisystems/android_device_nubia_sm8650-common) | `device/nubia/sm8650-common` | [`cnb`](https://github.com/nukisystems/android_device_nubia_sm8650-common/tree/cnb) | [`011ffef`](https://github.com/nukisystems/android_device_nubia_sm8650-common/commit/011ffef) |
| [`proprietary_vendor_nubia_cerro`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro) | `vendor/nubia/cerro` | [`cnb`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro/-/tree/cnb) | [`c28dcb4`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro/-/commit/c28dcb4) |
| [`proprietary_vendor_nubia_sm8650-common`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common) | `vendor/nubia/sm8650-common` | [`cnb`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common/-/tree/cnb) | [`9bc8a04`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common/-/commit/9bc8a04) |
| [`packages_apps_NubiaParts`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts) | `packages/apps/NubiaParts` | [`cnb`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts/tree/cnb) | [`09b3a58`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts/commit/09b3a58) |
| [`hardware_dolby`](https://github.com/Evolution-X-Devices/hardware_dolby) | `hardware/dolby` | [`cnb`](https://github.com/Evolution-X-Devices/hardware_dolby/tree/cnb) | [`8b67465`](https://github.com/Evolution-X-Devices/hardware_dolby/commit/8b67465) |
| [`kernel_nubia_sm8650`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650) | `kernel/nubia/sm8650` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650/tree/cnb) | [`ce0a3f0`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650/commit/ce0a3f0) |
| [`kernel_nubia_sm8650-devicetrees`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees) | `kernel/nubia/sm8650-devicetrees` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees/tree/cnb) | [`2047747`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees/commit/2047747) |
| [`kernel_nubia_sm8650-modules`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules) | `kernel/nubia/sm8650-modules` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules/tree/cnb) | [`4efca25`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules/commit/4efca25) |

Branch `cnb` is Cinnamon Bun, the Android 17 codename (the Android 16 branch is `bka` — Baklava).

---

## Patches

[`patches/`](patches/) holds ready diffs against the commits listed above:

| File | Tree | Contents |
| :--- | :--- | :--- |
| `0001-device_nubia_cerro.patch` | `device/nubia/cerro` | `infinity_cerro` product, `product.prop` with About-phone properties, BoardConfig hook |
| `0002-device_nubia_sm8650-common.patch` | `device/nubia/sm8650-common` | `ComponentStore` size in ABI checks and `extract-files.py`, reserved partition sizes, dead ViPER ref |
| `0003-packages_apps_NubiaParts.patch` | `packages/apps/NubiaParts` | domain moved to platform policy, 202504 compat mapping, Trust service access, UDC black dot |
| `0004-hardware_dolby.patch` | `hardware/dolby` | `vendor_audio_prop` sepolicy, VINTF manifest and compatibility matrix |
| `0005-frameworks_base_SystemUI.patch` | `frameworks/base` | retry instead of crash on navbar creation, centred-clock container |
| `0006-proprietary_vendor_nubia_sm8650-common.patch` | `vendor/nubia/sm8650-common` | LOWI log level |

Apply from the root of the matching tree:

```bash
cd device/nubia/cerro && git apply /path/to/patches/0001-device_nubia_cerro.patch
```

> **The codec2 blob patch is deliberately not among the diffs:** it changes 4 bytes in three proprietary binaries, which should not be redistributed here. The build script patches them idempotently (step 5 in [`build-infinity-cerro.sh`](build-infinity-cerro.sh)).

---

## Building from source

```bash
bash build-infinity-cerro.sh
```

The script handles everything: resets tracked script edits before updating, runs `repo init`/`sync` of branch `17`, writes `.repo/local_manifests/cerro.xml`, applies all 13 fixes **idempotently**, runs `m installclean` automatically on version bumps (preserving Soong/Ninja and `ccache`), and builds `m bacon`.

Useful overrides:

```bash
NO_SYNC=1        bash build-infinity-cerro.sh   # rebuild without syncing
SYNC_ONLY=1      bash build-infinity-cerro.sh   # sources only
INSTALLCLEAN=0   bash build-infinity-cerro.sh   # skip installclean
WIPE_OUT=1       bash build-infinity-cerro.sh   # wipe out/ completely
WITH_GAPPS=false bash build-infinity-cerro.sh   # build VANILLA without GApps
VARIANT=user     bash build-infinity-cerro.sh   # user build (default: userdebug)
BUILD_THREADS=10 bash build-infinity-cerro.sh   # lower parallelism on tighter RAM
```

Building from scratch requires ~300 GB free (sources ~145 GB + `out/` ~155 GB); incremental updates need ~60 GB. The script enters the `rom` distrobox container automatically and holds a `systemd-inhibit` lock so the machine stays awake.

---

## Licences

The build/flash scripts (`build-infinity-cerro.sh`, `flash-ota.sh`) and the black-dot code (`UdcDot.java`) are [Apache-2.0](LICENSE).

The device trees, the kernel, `hardware/dolby` and the vendor blobs belong to their authors (nukisystems, Evolution-X-Devices, Qualcomm, nubia) and are not duplicated here — the table above pins the exact revisions.
