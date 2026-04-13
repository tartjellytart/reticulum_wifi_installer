# reticulum_wifi_installer

ESP32 firmware project for Reticulum WiFi interface testing.

This repository currently boots firmware, initializes the HAL, and loops through status messages.

## Prerequisites

- ps1 script tested Windows with PowerShell
- Rust ESP toolchain (this repo uses `rust-toolchain.toml` channel `esp`)
- ESP32 environment and flashing tools in workflow

### Currently required local repositories

`Cargo.toml` uses local path dependencies at the moment, since the first attempt to make reticulum compatible with the esp32 involved updating the esp-hal crate to target xtensa boards. This was insufficent, but now that using the idf framework directly allows booting, this will need to be cleaned up later

For now though sure these paths exist relative to this repo:

- `../reticulum-rs`
- `../esp-hal/esp-hal`
- `../esp-hal/esp-rom-sys`
- `../esp-hal/esp-alloc`
- `../esp-hal/esp-rtos`
- `patches/rlsf`

## Required external IDF app setup

Before using your flash workflow, run the external IDF app setup script:

```powershell
.\scripts\setup_external_idf_app.ps1 -RemoteUrl <YOUR_IDF_APP_GIT_URL>
```

Optional destination path:

```powershell
.\scripts\setup_external_idf_app.ps1 -RemoteUrl <YOUR_IDF_APP_GIT_URL> -DestinationPath ..\reticulum-rust-idf-app
```

What this script does:

- Clones the IDF app repo if missing
- Or updates it with `git fetch` and `git pull --ff-only` if it already exists
- Prints the resulting path to use in your flashing flow

## Build and run this project

From the repository root:

```powershell
cargo build
```

Build release binary:

```powershell
cargo build --release
```

Run command (host execution is not expected for this firmware target):

```powershell
cargo run --bin reticulum_wifi_installer
```

Use your existing ESP32 flash/monitor workflow to program and observe logs.

## Notes

- Entry point is in `src/bin/main.rs` using `app_main` for ESP-IDF bootloader compatibility.
- `build.rs` links required scripts/libraries and installs a linker error-handling hook.
- Current firmware intentionally skips WiFi initialization for minimal boot testing.
