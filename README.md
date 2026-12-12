# ButtonTest

Minimal native iOS app: Swift 6, SwiftUI, iOS 17+, no external dependencies.
Dark background, one centered purple rounded button. Tapping it changes the
label from `IT WORKS` to `SUCCESS`.

This exists to prove an iOS build/sign/install path works before starting the
real project. It is not AURAL.

## Structure

```
ButtonTest/
├── ButtonTest.xcodeproj/
│   ├── project.pbxproj
│   └── xcshareddata/xcschemes/ButtonTest.xcscheme   # shared scheme, CLI-friendly
├── ButtonTest/
│   ├── ButtonTestApp.swift
│   ├── ContentView.swift
│   └── Assets.xcassets/                             # AccentColor, AppIcon
├── ExportOptions/
│   ├── Development.plist                            # install on registered devices
│   └── AdHoc.plist                                  # ad-hoc distribution
├── make-ipa.sh                                      # archive + export one command
└── .gitignore
```

Build settings live in the target; the Info.plist is generated
(`GENERATE_INFOPLIST_FILE = YES`), so there is no stray plist to drift.

| Setting | Value |
| --- | --- |
| `IPHONEOS_DEPLOYMENT_TARGET` | `17.0` |
| `SWIFT_VERSION` | `6.0` |
| `PRODUCT_BUNDLE_IDENTIFIER` | `com.example.ButtonTest` (change it) |
| `TARGETED_DEVICE_FAMILY` | iPhone + iPad |
| Signing | Automatic, `DEVELOPMENT_TEAM` empty until you set yours |

## Open it

Requires **macOS** with **Xcode 16 or newer** (Swift 6 toolchain).

```bash
open ButtonTest.xcodeproj
```

Select the ButtonTest target → Signing & Capabilities → pick your Team. Xcode
then registers the device and manages the provisioning profile.

## Run

- Simulator: pick any iPhone (iOS 17+) and press ⌘R.
- Device: connect the iPhone, enable Developer Mode on it
  (Settings → Privacy & Security → Developer Mode), select it as the
  destination and press ⌘R.

## Signed IPA

Command line (fastest), one command:

```bash
DEVELOPMENT_TEAM=YOURTEAMID ./make-ipa.sh development   # or: ad-hoc
```

Output: `build/export-development/ButtonTest.ipa`

Equivalent by hand:

```bash
xcodebuild archive \
  -project ButtonTest.xcodeproj -scheme ButtonTest \
  -configuration Release -destination "generic/platform=iOS" \
  -archivePath build/ButtonTest.xcarchive \
  DEVELOPMENT_TEAM=YOURTEAMID CODE_SIGN_STYLE=Automatic \
  -allowProvisioningUpdates

xcodebuild -exportArchive \
  -archivePath build/ButtonTest.xcarchive \
  -exportPath build/export \
  -exportOptionsPlist ExportOptions/Development.plist \
  -allowProvisioningUpdates

# verify before trusting it
unzip -l build/export/ButtonTest.ipa | head
codesign -dv --verbose=4 build/export/Payload/ButtonTest.app
```

`Development.plist` needs a real Team and a registered device (free Apple ID
works, 7-day profile). `AdHoc.plist` needs a paid Apple Developer Program
membership, the device UDIDs in the profile, and
`REPLACE_WITH_AD_HOC_PROFILE_NAME` filled in.

### Installing the resulting IPA

- macOS: Xcode → Window → Devices and Simulators → drag the IPA in, or
  `xcrun devicectl device install app --device <UDID> <path>.ipa`.
- Windows: the IPA must already be signed. iDescriptor (installed on this
  machine) or Apple Devices can push a signed IPA; Sideloadly / AltStore can
  re-sign with your Apple ID instead.

Note: `com.example.ButtonTest` is a placeholder. Use a unique bundle ID; with a
free Apple ID every bundle ID you use is registered against that account.
