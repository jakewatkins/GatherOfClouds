# Gather of Clouds

A minimal macOS app for playing YouTube playlists in a small, always-available window. Built for ambient music and background videos that should stay out of the way while you work.

![Gather of Clouds](gatherOfClouds-icon.png)

## What it does

Hosts a YouTube playlist in a compact floating window. A gear icon in the corner opens a settings sheet where you pick a playlist from a bundled list — click one and it starts playing. That's it.

The window is sized to stay unobtrusive (minimum 300×200pt) and remembers your last-used playlist between launches.

## Requirements

- macOS 13 or later
- Xcode 15+ (to build from source)

## Installation

Download the latest `GatherOfClouds.dmg` from [Releases](../../releases), open it, and drag the app to your Applications folder.

## Building from source

```
git clone https://github.com/jakewatkins/GatherOfClouds.git
open GatherOfClouds.xcodeproj
```

Build and run with Cmd+R in Xcode.

## Customizing playlists

The bundled playlist list lives in `GatherOfClouds/playlists.json`:

```json
[
    { "name": "Ambient - snow", "url": "https://youtube.com/playlist?list=..." },
    { "name": "work music - ambient", "url": "https://youtube.com/playlist?list=..." }
]
```

Add, remove, or rename entries, then rebuild. Each entry needs a `name` (shown in the picker) and a `url` (any YouTube playlist URL).

## Tech

Swift + SwiftUI + WKWebView. No dependencies beyond the system frameworks.
