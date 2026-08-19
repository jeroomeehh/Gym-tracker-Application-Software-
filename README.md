# 🏋️ Mobile Ubiquitous Gym Tracker

An end-to-end **embedded systems + mobile app** group project that turns a wearable Arduino board into a real-time workout tracker. An Arduino Nano 33 BLE Sense is worn on the body during exercise, where it samples motion data, classifies the activity (e.g. squatting vs. resting) using an on-device machine learning model, and streams live predictions over Bluetooth Low Energy to a companion Flutter mobile app — which counts reps, times the session, and logs workout history.

**LiveDemo Link: https://jeroomeehh.github.io/Gym-tracker-Application-Software-/**

> **About this repo:** This was a team project built for a university module. **My primary contribution was the Flutter mobile app** (UI/UX, screen flow, BLE client integration, and state/timer logic for rep counting), and I also contributed to the **Arduino/embedded side** (BLE service setup and integration work alongside teammates who led the ML/DSP pipeline). See [My Contributions](#my-contributions) below for specifics. I'm sharing this repo to showcase the full system, but credit for the on-device ML/signal-processing pipeline belongs to my teammates.

## What it does

1. **Wear it** — An Arduino Nano 33 BLE Sense is attached to the body during a workout.
2. **Sense it** — The onboard IMU continuously samples 3-axis accelerometer data at 125 Hz.
3. **Classify it** — Firmware extracts statistical and frequency-domain features from a sliding window of samples and classifies the current motion using a K-Nearest Neighbors model trained offline and embedded on the device.
4. **Stream it** — The classification result is broadcast over BLE as a live characteristic notification.
5. **Track it** — The Flutter app scans for and connects to the board, listens for predictions, and turns them into rep counts and workout timers for running, squats, and push-ups, with login/registration and workout history screens.

## Architecture

```mermaid
flowchart LR
    subgraph Wearable["Arduino Nano 33 BLE Sense"]
        A[IMU Accelerometer] --> B[Sliding Window Buffer]
        B --> C["Feature Extraction (Stats + FFT)"]
        C --> D[Standardization]
        D --> E["KNN Classifier"]
        E --> F[BLE Characteristic]
    end
    F -- "BLE Notify" --> G[Flutter Mobile App]
    subgraph Mobile["Flutter App"]
        G --> H[Rep / Time Counter]
        H --> I[Workout History]
    end
```

## My Contributions

This was a group project, so the breakdown below is specifically what I worked on:

- **Flutter mobile app (primary contribution)** — Built out the majority of the app in [gym_mobile_flutter/gym_mobile_flutter/dart_files](gym_mobile_flutter/gym_mobile_flutter/dart_files/), including:
  - Multi-screen navigation and UI for login, registration, workout selection, and per-exercise flows (running, squats, push-ups)
  - BLE client integration with `flutter_blue_plus` — scanning for the Arduino board, connecting, and subscribing to live classification notifications
  - `Timer`-based rep counting and session logic that turns raw BLE predictions into workout stats
  - Runtime permission handling (Bluetooth/location) via `permission_handler` and the Android manifest configuration
  - Workout history screen
- **Arduino / embedded (secondary contribution)** — Worked with a teammate on the BLE side of the firmware in [Arduino - Mobile/src/main.cpp](Arduino%20-%20Mobile/src/main.cpp), specifically the GATT service/characteristic setup and advertising configuration used to stream classification results to the app.
- The on-device **signal processing (FFT/feature extraction) and KNN classifier** were primarily developed by teammates.

## Skills demonstrated

**Mobile app development (Flutter / Dart)** — *my main focus on this project*
- Cross-platform UI development with `StatefulWidget`/state management, `Timer`-based live counters, and custom theming
- Asynchronous programming: BLE scan/connect flows, stream subscriptions, permission request handling (`permission_handler`)
- Multi-screen navigation (login, registration, workout selection, exercise-specific tracking, history)
- Runtime permission handling and Android manifest configuration for Bluetooth/location access

**Wireless communication protocols**
- BLE central-role scanning, connection, service discovery, and characteristic notifications on the mobile side (`flutter_blue_plus`)
- Contributed to the **Bluetooth Low Energy (BLE)** GATT service/characteristic and advertising setup on the firmware side

**Embedded systems & C++** *(team contribution — I supported the BLE integration piece)*
- Real-time sensor sampling and buffering on a microcontroller (Arduino Nano 33 BLE Sense, `Arduino_LSM9DS1`)
- Digital signal processing: sliding-window feature extraction and FFT-based frequency analysis (`arduinoFFT`)
- Statistical feature engineering: mean, variance, standard deviation, RMS, skewness, kurtosis per axis
- Implementing a machine learning inference pipeline from scratch in C++ (feature standardization + K-Nearest Neighbors classification with no ML runtime/library)
- Embedded firmware structure and build tooling with **PlatformIO**

**Machine learning** *(team contribution)*
- Offline training and export of a KNN model (reference points, labels, scaler parameters) to a portable format (`knn_model_data.json`) for on-device deployment
- Feature standardization (z-score scaling) matched between training and inference environments

**Software engineering practices**
- Clear separation of concerns between firmware (sensing/inference) and app (presentation/UX)
- Reproducible builds via `platformio.ini` and `pubspec.yaml` dependency management
- Collaborating on a shared repo across firmware and mobile codebases as a team

## Project Structure

- **`Arduino - Mobile/`** — PlatformIO firmware for the Arduino Nano 33 BLE Sense. Reads IMU accelerometer data, extracts features (with FFT) over a sliding window, classifies activity using a pre-trained KNN model (`knn_model_data.json`), and broadcasts predictions via BLE.
- **`gym_mobile_flutter/gym_mobile_flutter/`** — Flutter mobile app source. Includes login/registration, workout selection, per-exercise tracking screens (running, squats, push-ups), and workout history.

## Getting Started

### Arduino Firmware
1. Open the `Arduino - Mobile/` folder in [PlatformIO](https://platformio.org/).
2. Connect an Arduino Nano 33 BLE Sense.
3. Build and upload the firmware.

### Flutter App
1. Navigate to `gym_mobile_flutter/gym_mobile_flutter/`.
2. Run `flutter pub get` to install dependencies.
3. Run `flutter run` to launch the app on a connected device or emulator.
4. Pair with the Arduino board via BLE from within the app to start tracking a workout.

## Tech Stack

| Layer | Technology |
|---|---|
| Firmware | C++, Arduino framework, PlatformIO |
| Sensing | `Arduino_LSM9DS1` (IMU) |
| Signal Processing | `arduinoFFT` |
| On-device ML | Custom KNN classifier (hand-implemented) |
| Wireless | Bluetooth Low Energy (`ArduinoBLE`, `flutter_blue_plus`) |
| Mobile App | Flutter, Dart |
| Permissions | `permission_handler` |
