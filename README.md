# Xiaomi Dolby (Universal DSP & UI)

Modern Material 3 Expressive audio control app and universal Magisk / KernelSU / APatch module combining **Dolby Atmos**, **Xiaomi Sound (Mi Sound)**, and an optional **64-bit DSP extension** (`libdax_fx.so`).

## Features

- **Dolby Atmos Engine:** Full profile control (Dynamic, Movie, Music, Custom), native 20-band Graphic Equalizer, Intelligent Equalizer, Dialogue Enhancer, Bass Enhancer, Virtualizer, Stereo Widening, and Volume Leveler.
- **Xiaomi Sound (Mi Sound):** Stock Xiaomi Sound profiles, headset presets, 10-band equalizer, and 3D Surround routing with clean engine switching between Dolby and Xiaomi Sound.
- **Optional DSP Extension (Headphones & Bluetooth):** Adds **ViPER bass**, **Dynamic system**, and **ViPER clarity** inside Dolby Advanced Settings with instant off/on bypass, automatic voice/call suspension, and zero background overhead when turned off.
- **24-bit Output & 32-bit Float Mixing:** Processes effects in 32-bit float through AudioFlinger without downsampling to 16-bit on 24-bit HAL outputs.
- **Smart Per-Device & Per-App Profiles:** Remembers separate audio settings per Bluetooth device and switches profiles automatically per app, plus AutoEQ preset import/export.

## How It Works

The flashable `XiaomiDolby-DSP-Addon-arm64.zip` module installs everything needed for universal AOSP ROMs:

- `/system_ext/priv-app/XiaomiDolby/XiaomiDolby.apk` — Universal signed app (no `sharedUserId` platform-key lock).
- `/system_ext/etc/permissions/privapp-permissions-dolby.xml` — Privileged permissions whitelist.
- `/system_ext/etc/sysconfig/preinstalled-packages-platform-dolby.xml` — User-type preinstall config.
- `/vendor/lib64/soundfx/libdax_fx.so` — 64-bit DSP effect library.
- Automatic `audio_effects.xml` / `.conf` patching — Registers `dax_fx` and removes `music_helper` so `AudioFlinger` never suspends Session 0 DSP effects.

## Installation

1. Download `XiaomiDolby-DSP-Addon-arm64.zip` from the **Releases** page.
2. If an older ViPER4Android module is installed, uninstall it first and reboot.
3. Flash `XiaomiDolby-DSP-Addon-arm64.zip` in **Magisk**, **KernelSU**, or **APatch**, then reboot.

## Notes

- **Gaming:** Extra DSP effects (ViPER bass / Dynamic system / ViPER clarity) use additional CPU and RAM. Turn those toggles off while gaming for best performance.
- **Optional DSP:** Native Dolby DAP already delivers stock-grade tuning out of the box — you can leave the extra DSP toggles off whenever you don't need them.
