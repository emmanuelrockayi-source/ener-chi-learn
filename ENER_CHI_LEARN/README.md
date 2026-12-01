# ENER-CHI LEARN — starter project

This project contains:
- `lib/main.dart`: Flutter Android app starter with Home, Learn, Practice quiz and About sections.
- `pubspec.yaml`: Flutter dependencies, including Google Mobile Ads.
- `web_preview/index.html`: a lightweight clickable preview that can be opened in a mobile browser without installing Flutter.

## Preview on your Android phone
1. Extract this ZIP using your phone's file manager.
2. Open `web_preview/index.html` with Chrome or another browser.
3. Try Home, Learn, opening a level and subject, Practice and About.
This browser preview is for checking the layout and navigation; it is not the installed Android app and does not show real AdMob ads.

## Build the actual Android app
A Flutter SDK build environment is required. A phone browser alone cannot reliably compile and sign a Flutter APK.
From a Flutter-enabled environment:
1. Run `flutter create . --platforms=android`.
2. Run `flutter pub get`.
3. Run `flutter run` on an Android emulator/device.
4. For release: `flutter build appbundle --release`.

## AdMob safety/configuration
The Flutter code uses Google's official test banner ad-unit ID. It is for development/testing only.
Before release, create an AdMob app and banner ad unit, replace the test ad-unit ID with your own, and add the AdMob App ID to AndroidManifest.xml as instructed by the current Google Mobile Ads Flutter documentation. Implement an appropriate privacy policy and consent flow. Do not click your own live ads.
A parent/guardian must manage monetization accounts if the developer is under 18.

## Important scope
This is an initial prototype with sample lessons and a small quiz. It does not yet include student accounts, cloud storage, downloadable course packs, full CBT administration, analytics, or a production privacy/consent system. Add and review curriculum content before public use.
