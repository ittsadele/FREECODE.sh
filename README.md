# Freecode iOS App (SwiftUI Wrapper)

A lightweight native SwiftUI `WKWebView` wrapper for **https://freecode.sh/app** with a GitHub Actions workflow that builds an unsigned **`Freecode.ipa`** you can sideload onto your iPhone.

## What's included

- Native SwiftUI iOS 16+ app (`FreecodeApp/`)
- Persistent login/cookies/storage (`WKWebsiteDataStore.default()`)
- Swipe back & forward navigation gestures
- Pull-to-refresh
- Top loading progress bar and offline/error retry screen
- Native iOS alerts, confirms, and prompts
- Keeps `freecode.sh` and common sign-in domains inside the app; opens external links in Safari
- Camera, Photo Library, and Microphone permission descriptions for attachments/voice input
- Dark/light mode adaptive launch background (`LaunchBackground`)
- Automated macOS build workflow (`.github/workflows/build-ipa.yml`)

---

## Option 1: Build the `.ipa` without a Mac (GitHub Actions)

1. **Create a new GitHub repository** (public or private) and upload all files from this project. Make sure the hidden `.github/workflows/build-ipa.yml` file is included.
2. Push to `main` (or open the **Actions** tab → **Build Unsigned IPA** → **Run workflow**).
3. Wait a couple of minutes for the macOS runner to finish.
4. Click the completed workflow run and download **`Freecode-ipa`** from the **Artifacts** section.
5. Unzip the download to get **`Freecode.ipa`**.

## Option 2: Build locally on a Mac

```bash
brew install xcodegen
xcodegen generate
open Freecode.xcodeproj
```

Then select your Apple ID under **Signing & Capabilities** and run directly on your iPhone (or archive to export an `.ipa`).

---

## How to sideload `Freecode.ipa` to your iPhone

Because the workflow produces an **unsigned** `.ipa`, you'll sign and install it with your preferred sideloading tool:

- **Sideloadly** (Windows / macOS) — drop `Freecode.ipa`, enter your Apple ID, and install over USB or Wi-Fi.
- **AltStore / SideStore** — import `Freecode.ipa` in the app to install and auto-refresh.
- **TrollStore** (if your iOS version supports it) — install `Freecode.ipa` permanently without weekly re-signing.

---

## Customizing the app icon

1. Prepare a **1024×1024 PNG** icon (no transparency).
2. Save it as `FreecodeApp/Assets.xcassets/AppIcon.appiconset/AppIcon.png`.
3. Add `"filename" : "AppIcon.png"` inside the image entry in `FreecodeApp/Assets.xcassets/AppIcon.appiconset/Contents.json`.
4. Commit and push to trigger a fresh `.ipa` build.

## Changing the URL

Edit `appURL` in `FreecodeApp/ContentView.swift`:

```swift
private let appURL = URL(string: "https://freecode.sh/app")!
```
