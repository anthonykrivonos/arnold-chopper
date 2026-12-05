# Building Arnold Chopper

On a Mac with current Apple Command Line Tools (`xcode-select --install`), clone the repository and run `./build.sh`. This fetches the pinned revision of Apple’s AudioUnitSDK, builds for Intel and Apple silicon, installs the component in your account and runs Apple’s Audio Unit validator. Use `./build.sh --no-install` to build without installing. The installed component needs macOS 12 or later, not the compiler.

## Tests

After installing the component, run these commands from the repository root:

```sh
clang++ -std=c++23 -fobjc-arc -O2 -ISource Tests/AnalysisTest.cpp Source/Analysis.cpp Source/VocalDetector.mm -framework AudioToolbox -framework Accelerate -framework CoreFoundation -framework Foundation -framework SoundAnalysis -framework CoreMedia -o build/AnalysisTest && build/AnalysisTest
clang++ -std=c++23 -fobjc-arc -ISource Tests/HostTest.mm -framework AudioToolbox -framework AppKit -framework AudioUnit -o build/HostTest && build/HostTest
Tests/kanye_test.sh
```

The last test compares suggested sections with known sample locations in `Tests/kanye_references.tsv`. Each location should appear among the first three ideas. Missing songs in `~/Music/Chipmunk Soul` are skipped.

## Package a release

`Tools/package.sh` builds an **unsigned preview** for local testing in `build/packages/`. It includes the universal component and its licenses, with no songs, install scripts, or developer tools. The installer targets the current user’s Library. Push a tag matching `v<bundle-version>-preview.<number>` to build and publish a GitHub **prerelease**. The workflow does not mark unsigned builds as stable.

For a public stable release, set `APP_IDENTITY` and `INSTALLER_IDENTITY` to the names of your Developer ID Application and Developer ID Installer identities in Keychain. Set `NOTARY_PROFILE` to a configured `notarytool` keychain profile. Run `Tools/package.sh --release`. It signs the plug-in and installer, submits the package to Apple, staples the notarization ticket and checks Gatekeeper before placing the finished package in `build/packages/`. Upload the resulting `.pkg` and matching `.sha256` to a GitHub Release tagged with its bundle version. Test a downloaded copy on a second Mac before announcing it.

## How the sampler picks a section

Arnold Chopper looks for a sung phrase whose chords and melody repeat, ignoring changes of key. It offers occurrences of that hook first, earliest first. For other suggestions it weighs singing (using macOS Sound Analysis), repetition, tone, drum level and loudness. The first vocal entrance gets extra weight. The search adjusts suggested starts near vocal entrances and estimated half-bar boundaries so a chop can include the singer’s pickup.

## Screenshots

```sh
clang++ -std=c++23 -fobjc-arc -ISource Tools/Screenshot.mm -framework AppKit -framework AudioToolbox -framework AudioUnit -o build/Screenshot
build/Screenshot "song.wav" docs/screenshot.png 90 60 64
```

This renders the installed instrument at 90 BPM with notes 60 and 64 held. Add `17=3` to select drum kit 3; parameter IDs are in `Source/Shared.h`.
