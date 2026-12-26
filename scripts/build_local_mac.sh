#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
export SIDESCREEN_LOCAL=1
swift build --package-path MacHost -c release
bin=$(swift build --package-path MacHost -c release --show-bin-path)
app="build/SideScreen Plus.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$bin/SideScreen" "$app/Contents/MacOS/SideScreen"
cp MacHost/Resources/AppIcon.icns "$app/Contents/Resources/"
python3 - "$app" <<'PY'
import sys,plistlib,pathlib
root=pathlib.Path(sys.argv[1])
info=dict(CFBundleIdentifier="io.github.leafhao.SideScreenPlus",
    CFBundleName="SideScreen Plus", CFBundleExecutable="SideScreen",
    CFBundleIconFile="AppIcon", CFBundlePackageType="APPL",
    CFBundleShortVersionString=pathlib.Path("VERSION").read_text().strip(),
    CFBundleVersion="1.3.0.4", LSUIElement=True, LSMinimumSystemVersion="13.0",
    NSHighResolutionCapable=True,
    NSScreenCaptureUsageDescription="Share the main desktop or an extended display with the connected tablet.",
    NSLocalNetworkUsageDescription="Connect to the Android tablet on the local network.",
    NSBonjourServices=["_sidescreen._tcp"])
(root/"Contents/Info.plist").write_bytes(plistlib.dumps(info))
PY
bash scripts/sign_app.sh "$app" -
ditto -c -k --keepParent "$app" build/SideScreen-Plus-mac.zip
