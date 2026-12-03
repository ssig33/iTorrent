# iTorrent

A torrent client for iOS and iPadOS. This repository is a fork of [XITRIX/iTorrent](https://github.com/XITRIX/iTorrent) that you build yourself and install on your own device. There are no prebuilt binaries.

## Requirements

- An Apple Silicon Mac with Xcode 27.1 or later
- iOS / iPadOS 27.1 or later on the target device
- [Homebrew](https://brew.sh) packages:

```sh
brew install xcodegen cmake boost
```

## Getting the source

The dependencies live in nested submodules, so clone recursively:

```sh
git clone --recursive https://github.com/ssig33/iTorrent.git
cd iTorrent
```

## Signing

The signing identity is defined in `project.yml`. Replace these with your own before building for a device:

- `DEVELOPMENT_TEAM`
- `PRODUCT_BUNDLE_IDENTIFIER` of the `iTorrent` and `ProgressWidgetExtension` targets

The app and its widget share data through an app group. Its identifier appears in `iTorrent/Core/Assets/iTorrent.entitlements`, `ProgressWidget/ProgressWidgetExtension.entitlements` and `iTorrent/Utils/UserDefaults+AppGroup.swift`, and has to be the same in all three.

## Building

The Xcode project is not checked in. It is generated from `project.yml` by [XcodeGen](https://github.com/yonaskolb/XcodeGen):

```sh
make generate
```

This also generates the libtorrent Xcode project with CMake the first time it runs.

### Simulator

```sh
make iOS      # build
make iOSRun   # build, install and launch on the "iPhone Air" simulator
```

### Device

Run `make generate`, open `iTorrent.xcodeproj` in Xcode, select your device and run the `iTorrent` scheme.

Run `make generate` again whenever `project.yml` changes or source files are added or removed.

## License

MIT. See [LICENSE.txt](LICENSE.txt).
