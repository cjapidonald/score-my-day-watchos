# Score My Day — watchOS

Independent watchOS companion. Quick-log deeds from your wrist; data syncs with the iPhone app via the same iCloud/CloudKit container (`iCloud.com.Donald.matrix`).

## Features (v1)

- Vertical scrolling list of non-archived deeds (sorted by `sortOrder`).
- Tap a row to log +1 (haptic feedback).
- Pull-to-refresh.
- Empty state prompts the user to create deeds on the iPhone.

Out of scope for v1: complications, watch face, score header, long-press undo, settings, add/edit deed.

## Project layout

```
watch os/
├── project.yml                          # xcodegen spec
├── ScoreMyDayWatch.xcodeproj/           # generated, do NOT hand-edit
└── ScoreMyDayWatch Watch App/
    ├── ScoreMyDayWatchApp.swift         # @main
    ├── Info.plist
    ├── ScoreMyDayWatch.entitlements
    ├── Services/
    │   ├── WatchAppEnvironment.swift
    │   └── WatchHaptics.swift
    └── UI/
        ├── WatchRootView.swift
        ├── DeedsListView.swift
        └── DeedRowView.swift
```

Shared sources (Models, Persistence, Repositories, CloudKitEnv, Color+Hex, Utilities) are referenced in place from `../score-my-day-ios/scoremyday2/` — no duplication.

## Build

Regenerate the Xcode project after editing `project.yml`:

```sh
cd "watch os"
xcodegen generate
```

Build for simulator:

```sh
xcodebuild -project ScoreMyDayWatch.xcodeproj \
  -scheme "ScoreMyDayWatch Watch App" \
  -configuration Debug \
  -destination 'platform=watchOS Simulator,name=Apple Watch Series 11 (46mm)' \
  -derivedDataPath build \
  build
```

## Bundle ID

`com.Donald.scoremyday2.watchapp`
