@echo off
echo === Build DompetKu Android APK (Capacitor) ===
call npm install
if not exist "android" (
  call npx cap add android
)
call npx cap sync android
cd android
call gradlew.bat assembleDebug
cd ..
copy /Y android\app\build\outputs\apk\debug\app-debug.apk DompetKu-debug.apk
echo.
echo SELESAI! File APK tersedia di: %CD%\DompetKu-debug.apk
pause
