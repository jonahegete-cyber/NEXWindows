# NEXWindows engine integration

## Selected engine

Use the upstream UTM iOS-SE codebase as the QEMU/TCG engine and display/input implementation. Do not copy isolated QEMU files into this small app: UTM contains the iOS VM lifecycle, SPICE display, input handling, helper extension, QEMU fork, and dependency build scripts.

Upstream:
- Source: https://github.com/utmapp/UTM
- iOS build guide: https://github.com/utmapp/UTM/blob/main/Documentation/iOSDevelopment.md
- License: Apache-2.0 for UTM itself; QEMU and bundled dependencies include additional licenses that must be preserved and reviewed.

## Build automation status

The repository's GitHub Actions workflow is configured to build the upstream `iOS-SE` target for arm64, package an unsigned UTM SE IPA, and upload the archive/package as a short-lived artifact.

Latest workflow: https://github.com/jonahegete-cyber/NEXWindows/actions/workflows/utm-se-engine.yml

Important: this workflow currently builds the **upstream UTM SE application**, not a completed NEXWindows app. Its output is an engine integration input. It is not signed for the user's Apple account, is not installable as-is on a stock iPhone, and does not contain NEXWindows' Windows picker or custom VM setup.

## Current NEXWindows code

- SwiftUI setup UI and Windows 10/11 selection: implemented as a prototype.
- ISO importer: copies a user-selected ISO into app-private storage.
- Virtual disk: creates a sparse raw disk container with a 25 GiB logical maximum.
- QEMU adapter: not integrated.
- VM lifecycle, display and input bridge: not integrated.
- Windows guest boot/install: not tested.
- NEXWindows signing and physical-device installation: not done.

## Required integration milestones

1. Complete the upstream UTM SE build and inspect the archive, app bundle, frameworks, and helper extension.
2. Integrate UTM's actual VM models and lifecycle APIs into NEXWindows; preserve all upstream and dependency license notices.
3. Configure an x86_64 PC machine profile, connect the locally stored Windows ISO, and attach the app's virtual disk.
4. Connect UTM's display and input controllers to the NEXWindows SwiftUI screen.
5. Build and test Windows 10 first on a physical iPhone; measure boot time, memory pressure, and usability.
6. Add Windows 11 only after checking firmware, TPM, Secure Boot, and device performance.
7. Sign the resulting NEXWindows app with an Apple-supported development profile and install it on the target iPhone.

## Device and performance constraints

- iOS does not provide Hypervisor.framework to ordinary iOS apps. x86_64 Windows must be CPU-emulated on an iPhone.
- UTM SE uses its threaded interpreter and does not require JIT, but is substantially slower than JIT-enabled UTM.
- iOS limits the memory an app can allocate. A Windows VM may be too slow or exceed the available memory; success on this iPhone is not guaranteed.
- The guest can run offline after the ISO and virtual disk are stored locally.
- Windows installation media and activation are not included. The user supplies their own legitimate installation media and license.

## Distribution constraints

An unsigned IPA is not a ready-to-install app on a stock iPhone. A signed development build requires a matching Apple development certificate and provisioning profile. Free developer signing expires after seven days and must be renewed; a GitHub build runner cannot invent or supply the user's signing identity.
