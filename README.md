# 🏋️ Mobile Ubiquitous Gym Tracker

An end-to-end **embedded systems + mobile app** project that turns a wearable Arduino board into a real-time workout tracker. An Arduino Nano 33 BLE Sense is worn on the body during exercise, where it samples motion data, classifies the activity (e.g. squatting vs. resting) using an on-device machine learning model, and streams live predictions over Bluetooth Low Energy to a companion Flutter mobile app — which counts reps, times the session, and logs workout history.

This project was built to demonstrate full-stack IoT development: from raw sensor signal processing and on-device machine learning in C++, through to a polished cross-platform mobile UI in Flutter, connected by a custom BLE communication protocol.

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

## Skills demonstrated

**Embedded systems & C++**
- Real-time sensor sampling and buffering on a microcontroller (Arduino Nano 33 BLE Sense, `Arduino_LSM9DS1`)
- Digital signal processing: sliding-window feature extraction and FFT-based frequency analysis (`arduinoFFT`)
- Statistical feature engineering: mean, variance, standard deviation, RMS, skewness, kurtosis per axis
- Implementing a machine learning inference pipeline from scratch in C++ (feature standardization + K-Nearest Neighbors classification with no ML runtime/library)
- Embedded firmware structure and build tooling with **PlatformIO**

**Machine learning**
- Offline training and export of a KNN model (reference points, labels, scaler parameters) to a portable format (`knn_model_data.json`) for on-device deployment
- Feature standardization (z-score scaling) matched between training and inference environments

**Wireless communication protocols**
- Designing and implementing a **Bluetooth Low Energy (BLE)** GATT service/characteristic for streaming live classification results
- Custom BLE advertising and scan-response packet configuration on the firmware side
- BLE central-role scanning, connection, service discovery, and characteristic notifications on the mobile side (`flutter_blue_plus`)

**Mobile app development (Flutter / Dart)**
- Cross-platform UI development with `StatefulWidget`/state management, `Timer`-based live counters, and custom theming
- Asynchronous programming: BLE scan/connect flows, stream subscriptions, permission request handling (`permission_handler`)
- Multi-screen navigation (login, registration, workout selection, exercise-specific tracking, history)
- Runtime permission handling and Android manifest configuration for Bluetooth/location access

**Software engineering practices**
- Clear separation of concerns between firmware (sensing/inference) and app (presentation/UX)
- Reproducible builds via `platformio.ini` and `pubspec.yaml` dependency management

## Project Structure

- **`Arduino - Mobile/`** — PlatformIO firmware for the Arduino Nano 33 BLE Sense. Reads IMU accelerometer data, extracts features (with FFT) over a sliding window, classifies activity using a pre-trained KNN model (`knn_model_data.json`), and broadcasts predictions via BLE.
- **`gym_mobile_flutter_submission-20250327T164923Z-001/`** — Flutter mobile app source. Includes login/registration, workout selection, per-exercise tracking screens (running, squats, push-ups), and workout history.

## Getting Started

### Arduino Firmware
1. Open the `Arduino - Mobile/` folder in [PlatformIO](https://platformio.org/).
2. Connect an Arduino Nano 33 BLE Sense.
3. Build and upload the firmware.

### Flutter App
1. Navigate to `gym_mobile_flutter_submission-20250327T164923Z-001/gym_mobile_flutter_submission/`.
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
