# Gym Tracker — GitHub Pages Demo

This branch (`gh-pages`) contains the **built, static output** deployed to GitHub Pages. It is not source code — it's generated automatically from the Flutter project on the [`main`](../../tree/main) branch and should not be edited directly (any changes here will be overwritten by the next deploy).

**Live demo:** https://jeroomeehh.github.io/Gym-tracker-Application-Software-/

## What's here

| File / folder | What it is |
|---|---|
| `index.html` | An **Android phone simulator** page. Loads the real Flutter app inside a phone-shaped frame, with a working status bar, Back/Home/Recent Apps nav buttons, and a green **"Simulate Workout Motion"** button. |
| `gym_app.html` | The actual compiled **Flutter web app** (the Gym Tracker UI itself), loaded inside the simulator's iframe. |
| `main.dart.js`, `flutter.js`, `flutter_bootstrap.js`, `flutter_service_worker.js`, `canvaskit/`, `assets/`, `icons/`, `manifest.json`, `favicon.png` | Standard Flutter web build output — compiled Dart, the CanvasKit renderer, app assets, and PWA metadata. |
| `.nojekyll` | Tells GitHub Pages not to run Jekyll processing, so folders like `assets/` and `canvaskit/` (which start with characters Jekyll would otherwise ignore) are served as-is. |

## Why a phone simulator?

The real app is designed to pair with an Arduino Nano 33 BLE Sense over Bluetooth — the board senses motion (e.g. a squat), classifies it on-device, and streams the result to the app to count reps. That hardware obviously isn't available when someone just opens a link in their browser.

So this demo build wraps the app in a phone frame and adds a **"Simulate Workout Motion"** button that sends the same `[1,0,0,0]` BLE-style reading the Arduino would send, letting anyone try out the rep-counting flow with no hardware — purely to showcase the frontend design and screen flow. A banner in the page explains this, and notes that login/sign-up fields aren't validated against anything real in this build.

## How this branch is generated

From the `main` branch, inside `gym_mobile_flutter/gym_mobile_flutter/`:

```bash
./build_demo_site.sh --base-href /Gym-tracker-Application-Software-/
```

This runs `flutter build web` (with the `--base-href` needed since this is a GitHub Pages *project* site served from a repo subpath, not the domain root) and then swaps the output so:
- `build/web/gym_app.html` = the real compiled Flutter app (Flutter always builds to `index.html`, so the script renames it)
- `build/web/index.html` = a copy of `web/phone.html`, the phone simulator wrapper

The contents of `build/web/` are then copied to the root of this branch and pushed, becoming the GitHub Pages site.

## Local development

To work on the app or the simulator, use the `main` branch instead — see its [README](../../blob/main/README.md) for setup instructions. This branch is deploy output only.
