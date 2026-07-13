#!/bin/bash
echo "Starting Android Build Process..."
flutter pub get
flutter build apk --release
echo "APK generated in build/app/outputs/flutter-apk/app-release.apk"
