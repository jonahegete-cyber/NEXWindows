# NEXWindows

Native iOS project for running a locally stored Windows 10/11 virtual machine on iPhone.

The Xcode project is in [`NEXWindows/`](NEXWindows/). The GitHub Actions workflow builds the iOS Simulator target on pushes and pull requests.

**Current status:** UI and local ISO import are present. The QEMU/UTM virtual-machine runtime is not yet integrated, so Windows cannot boot yet. A real Windows ISO and sufficient local storage are required. iOS emulation without JIT may be very slow.


CI uses the macOS 15 GitHub Actions runner to build the iOS Simulator target.

## iOS project generation

The iOS Xcode project is defined by `NEXWindows/project.yml`. Regenerate the project before opening it in Xcode:

```bash
cd NEXWindows
brew install xcodegen
xcodegen generate --spec project.yml
open NEXWindows.xcodeproj
```

The GitHub Actions workflow performs the same generation step before building the iOS Simulator target.
