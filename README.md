# Secure Banking App

An educational Android banking interface built with Flutter and Kotlin to demonstrate mobile application security concepts. Created for Mobile Programming at Sharif University of Technology.

This is a mock application: it is not connected to a bank, does not send SMS, and does not perform real transactions. Do not enter actual credentials or payment details.

## Features

- Local, time-limited OTP login and biometric/device authentication.
- Demo session token and phone-number storage with `flutter_secure_storage`.
- Device integrity indicators: root, emulator and debug-mode checks.
- SHA-256 APK signing-certificate comparison through a native Android MethodChannel.
- Screenshot blocking on sensitive Android screens via `FLAG_SECURE`.
- Security report, settings and logout; Persian right-to-left banking UI with mock account data.

## Screenshots

<p align="center">
  <img src="screenshots/biometric-login.png" alt="Biometric login" width="230" />
  <img src="screenshots/security-report.png" alt="Security status report" width="230" />
</p>

## Tech stack

Flutter / Dart · Kotlin · Material UI · Android MethodChannel · `local_auth` · `flutter_secure_storage` · `device_info_plus`

## Project structure

- `lib/views/` — app screens and navigation
- `lib/presenters/` — presentation and authentication logic
- `lib/services/` — OTP, secure storage, biometrics, integrity and native channel interfaces
- `lib/models/`, `lib/widgets/` and `lib/utils/` — state and reusable UI
- `android/` — native Android integration
- `assets/` — fonts and logo artwork

## Getting started

Use a compatible Flutter SDK (Dart 3.4 or newer, below 4.0) and Android development tools (JDK 17, Android SDK 36). A physical Android device is recommended for biometric and integrity checks.

```bash
flutter pub get
flutter run
```

The OTP is generated locally and displayed as a demo code. APK signature status may vary when built with a different signing certificate. Device checks and the comparison logic are demonstrations rather than production-grade defenses; use the security report to inspect the current environment.
