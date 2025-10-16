@echo off
echo ========================================
echo Village Auto Finder - Quick Start
echo ========================================
echo.

echo Step 1: Checking Flutter installation...
flutter --version
if %errorlevel% neq 0 (
    echo ERROR: Flutter is not installed or not in PATH
    echo Please install Flutter from https://flutter.dev
    pause
    exit /b 1
)
echo.

echo Step 2: Installing dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo.

echo Step 3: Checking Flutter doctor...
flutter doctor
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo To run the app, use one of these commands:
echo.
echo   flutter run              (Debug mode)
echo   flutter run --release    (Release mode)
echo.
echo To build APK:
echo   flutter build apk --release
echo.
echo For help, see README.md or SETUP.md
echo.
pause
