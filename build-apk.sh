#!/usr/bin/env bash
set -euo pipefail

echo "=== Build DompetKu Android APK (Capacitor) ==="
npm install
if [ ! -d "android" ]; then
  npx cap add android
fi
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
cd ..
cp android/app/build/outputs/apk/debug/app-debug.apk DompetKu-debug.apk
echo "SELESAI! File APK tersedia di: $(pwd)/DompetKu-debug.apk"
