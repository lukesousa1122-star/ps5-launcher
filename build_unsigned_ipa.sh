#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT="$ROOT/PS5InspiredLauncher.xcodeproj"
SCHEME="PS5InspiredLauncher"
DERIVED="$ROOT/build/DerivedData"
PRODUCTS="$DERIVED/Build/Products/Release-iphoneos"
APP="$PRODUCTS/PS5InspiredLauncher.app"
PAYLOAD="$ROOT/build/IPA/Payload"
IPA="$ROOT/build/PS5InspiredLauncher-unsigned.ipa"

if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "ERROR: Xcode command-line tools are required. Run this script on a Mac with Xcode installed."
  exit 1
fi

rm -rf "$ROOT/build"
mkdir -p "$ROOT/build"

echo "[1/4] Compiling for physical iOS devices..."
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -derivedDataPath "$DERIVED" \
  CODE_SIGNING_ALLOWED=NO \
  build

if [[ ! -d "$APP" ]]; then
  echo "ERROR: Build completed without the expected .app bundle: $APP"
  exit 2
fi

echo "[2/4] Checking app bundle structure..."
/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$APP/Info.plist" >/dev/null
/usr/libexec/PlistBuddy -c "Print :CFBundleExecutable" "$APP/Info.plist" >/dev/null

echo "[3/4] Packaging Payload/YourApp.app into an unsigned IPA..."
mkdir -p "$PAYLOAD"
ditto "$APP" "$PAYLOAD/PS5InspiredLauncher.app"
(
  cd "$ROOT/build/IPA"
  /usr/bin/zip -qry "$IPA" Payload
)

echo "[4/4] Verifying IPA archive..."
/usr/bin/unzip -t "$IPA"
echo
echo "SUCCESS: $IPA"
echo "This IPA is unsigned. Import it into KSign and sign it with a valid certificate/profile."
echo "No third-party dylibs or frameworks are bundled because this app currently uses Apple system frameworks only."
