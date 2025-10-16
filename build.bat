@echo off
echo ========================================
echo Building Village Auto Finder APK
echo ========================================
echo.
echo Building release APK...
flutter build apk --release
echo.
if %errorlevel% equ 0 (
    echo ========================================
    echo Build Successful!
    echo ========================================
    echo.
    echo APK Location:
    echo build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo You can now install this APK on Android devices.
) else (
    echo Build failed. Check errors above.
)
echo.
pause
