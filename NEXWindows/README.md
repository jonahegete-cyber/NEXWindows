# NEXWindows

NEXWindows is an iOS app project intended to run a real Windows 10 or Windows 11 virtual machine locally on an iPhone. The guest OS is intended to execute on-device, not in a browser or on a remote server.

## Implemented in this repository

- SwiftUI setup screen with Windows 10 / Windows 11 selection.
- User-selected ISO import into the app's private Application Support directory.
- Preliminary VM configuration presets.
- Sparse 25 GiB raw-disk container creation scaffold.
- Explicit engine status: Windows boot remains disabled until a real engine is integrated and tested.

## Current build status

The GitHub Actions workflow builds the upstream UTM SE iOS engine from the official UTM source. It is a prerequisite/build experiment, **not yet the NEXWindows app**. The resulting unsigned UTM SE package must still be inspected and integrated with this project's SwiftUI setup, local ISO storage, VM disk, and Windows-specific configuration.

[View the UTM SE build workflow](https://github.com/jonahegete-cyber/NEXWindows/actions/workflows/utm-se-engine.yml).

**There is currently no installable, working NEXWindows IPA.** A successful upstream UTM archive or unsigned UTM IPA alone does not mean NEXWindows is integrated, signed, or tested.

## Engine direction

The planned engine is upstream [UTM](https://github.com/utmapp/UTM), which uses QEMU. UTM SE supports x86_64 emulation without JIT but is significantly slower than JIT-enabled UTM. iOS does not expose Hypervisor.framework to ordinary iOS apps, so x86-64 Windows must be emulated on the iPhone CPU.

Official build instructions: [UTM iOS Development](https://github.com/utmapp/UTM/blob/main/Documentation/iOSDevelopment.md).

## Device constraints

- Windows x86-64 is CPU-emulated; performance may be very slow.
- iOS memory limits may prevent a full Windows VM from running reliably.
- Windows 11 firmware, TPM, Secure Boot, storage, and memory requirements need separate compatibility work and device testing.
- Once the ISO and VM disk are stored locally, the guest can operate offline.
- The user must supply legitimate Windows installation media and activation.

## Remaining engineering gates

1. Complete and inspect the upstream UTM SE build.
2. Integrate UTM's actual VM model, lifecycle, display, input, and storage code into NEXWindows.
3. Attach the app-local ISO and sparse disk image to a configured x86_64 VM.
4. Implement Windows 10 boot/install first; validate it on a physical iPhone.
5. Evaluate Windows 11 firmware/TPM/Secure Boot compatibility separately.
6. Sign the NEXWindows app using an Apple-supported development profile and test installation on the user's iPhone.

## Build and distribution

A native iOS app must be built with Xcode and signed using an Apple-supported signing method. A GitHub source repository or unsigned IPA is not a ready-to-install iPhone app. Signing requires the appropriate Apple developer identity and provisioning profiles; physical-device testing must be performed on an actual iPhone.
