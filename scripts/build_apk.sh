#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

./scripts/sync_web.sh
flutter pub get
flutter build apk --release

APK="build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "APK ready: $APK"