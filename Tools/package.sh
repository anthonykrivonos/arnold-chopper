#!/bin/bash
# Run on macOS. Default: an unsigned test installer. --release requires real identities.
set -euo pipefail
cd "$(dirname "$0")/.."
mode=${1:---preview}
case $mode in --preview) ;; --release) : "${APP_IDENTITY:?Developer ID Application required}" "${INSTALLER_IDENTITY:?Developer ID Installer required}" "${NOTARY_PROFILE:?notarytool keychain profile required}" ;; *) exit 2 ;; esac
./build.sh --no-install
bundle=ArnoldChopper.component
version=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' Resources/Info.plist)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
mkdir -p "$work/root" build/packages
ditto "build/$bundle" "$work/root/$bundle"
lipo "$work/root/$bundle/Contents/MacOS/ArnoldChopper" -verify_arch arm64 x86_64
if [[ $mode == --release ]]; then
  codesign --force --timestamp --options runtime --sign "$APP_IDENTITY" "$work/root/$bundle"
fi
codesign --verify --strict "$work/root/$bundle"
pkgbuild --analyze --root "$work/root" "$work/components.plist"
plutil -replace '0.BundleIsRelocatable' -bool false "$work/components.plist"
pkgbuild --root "$work/root" --component-plist "$work/components.plist" --install-location /Library/Audio/Plug-Ins/Components --ownership recommended --identifier com.anthony.ArnoldChopper.installer --version "$version" "$work/Plugin.pkg"
cat > "$work/Distribution.xml" <<'XML'
<installer-gui-script minSpecVersion="2">
<title>Arnold Chopper</title>
<domains enable_anywhere="false" enable_currentUserHome="true" enable_localSystem="false"/>
<options customize="never" require-scripts="false" hostArchitectures="arm64,x86_64"/>
<volume-check><allowed-os-versions><os-version min="12.0"/></allowed-os-versions></volume-check>
<choices-outline><line choice="plugin"/></choices-outline>
<choice id="plugin" title="Arnold Chopper"><pkg-ref id="com.anthony.ArnoldChopper.installer"/></choice>
<pkg-ref id="com.anthony.ArnoldChopper.installer">Plugin.pkg</pkg-ref>
</installer-gui-script>
XML
name="Arnold-Chopper-$version"; sign=()
if [[ $mode == --release ]]; then sign=(--sign "$INSTALLER_IDENTITY" --timestamp); else name+=-unsigned-preview; fi
productbuild --distribution "$work/Distribution.xml" --package-path "$work" ${sign[@]+"${sign[@]}"} "$work/$name.pkg"
if [[ $mode == --release ]]; then
  xcrun notarytool submit "$work/$name.pkg" --keychain-profile "$NOTARY_PROFILE" --wait
  xcrun stapler staple "$work/$name.pkg"
  xcrun stapler validate "$work/$name.pkg"
  spctl --assess --type install "$work/$name.pkg"
fi
mv "$work/$name.pkg" build/packages/
(cd build/packages && shasum -a 256 "$name.pkg" > "$name.pkg.sha256")
