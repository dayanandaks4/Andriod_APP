# 🎯 QUICK SETUP CHECKLIST

## ✅ Step-by-Step Setup (Copy & Paste Commands)

---

## 📋 BEFORE YOU START

### Check if Flutter is Already Installed:
```bash
flutter --version
```

✅ **If this works** → Skip to Step 3
❌ **If not found** → Start from Step 1

---

## 🚀 STEP 1: Install Flutter (15-30 min)

### For Windows:

```bash
# 1. Download Flutter
# Go to: https://docs.flutter.dev/get-started/install/windows
# Click "Download Flutter SDK"

# 2. Extract the downloaded ZIP file to:
# C:\flutter

# 3. Add to System PATH:
# - Press Win + X
# - Click "System"
# - Click "Advanced system settings"
# - Click "Environment Variables"
# - Under "User variables", find "Path"
# - Click "Edit"
# - Click "New"
# - Add: C:\flutter\bin
# - Click OK, OK, OK

# 4. Open NEW Command Prompt and verify:
flutter --version
```

### For macOS:

```bash
# 1. Download Flutter
cd ~/Downloads
# Download from: https://docs.flutter.dev/get-started/install/macos

# 2. Extract and move
cd ~
unzip ~/Downloads/flutter_macos_*_stable.zip
sudo mv flutter /usr/local/

# 3. Add to PATH
echo 'export PATH="$PATH:/usr/local/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# 4. Verify
flutter --version
```

### For Linux (Ubuntu):

```bash
# 1. Install dependencies
sudo apt-get update
sudo apt-get install curl git unzip xz-utils zip libglu1-mesa

# 2. Download Flutter
cd ~
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_*_stable.tar.xz

# 3. Extract
tar xf flutter_linux_*_stable.tar.xz

# 4. Add to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 5. Verify
flutter --version
```

---

## 🚀 STEP 2: Install Android Studio (20-40 min)

### All Platforms:

```bash
# 1. Download Android Studio
# Go to: https://developer.android.com/studio

# 2. Install with DEFAULT settings

# 3. On first launch:
# - Complete the setup wizard
# - Install Android SDK
# - Install Android Emulator (when prompted)

# 4. After installation, run this to accept licenses:
flutter doctor --android-licenses
# Type 'y' and press Enter for each license
```

---

## 🚀 STEP 3: Install VS Code (5 min)

```bash
# 1. Download VS Code
# Go to: https://code.visualstudio.com

# 2. Install with default settings

# 3. Open VS Code

# 4. Install Flutter & Dart extensions:
# - Press Ctrl+Shift+X (or Cmd+Shift+X on Mac)
# - Type: Flutter
# - Click Install on "Flutter" extension
# - Click Install on "Dart" extension (auto-suggested)

# 5. Restart VS Code
```

---

## 🚀 STEP 4: Setup Device (5-10 min)

### Option A: Use Android Emulator (Recommended for Testing)

```bash
# 1. Open Android Studio

# 2. Click "More Actions" → "Virtual Device Manager"
#    (or Tools → Device Manager if project is open)

# 3. Click "Create Device"

# 4. Select "Phone" → "Pixel 5" → Click Next

# 5. Download system image (if not downloaded):
#    - Select "Tiramisu" (Android 13) or latest
#    - Click Download
#    - Wait for download
#    - Click Next

# 6. Click Finish

# 7. Click the Play ▶️ button to start emulator

# 8. Wait for emulator to boot (1-2 minutes)
```

### Option B: Use Physical Android Phone

```bash
# 1. On your Android phone:
# - Go to Settings
# - Tap "About Phone"
# - Tap "Build Number" 7 times (enables Developer Mode)
# - Go back to Settings
# - Tap "Developer Options"
# - Enable "USB Debugging"

# 2. Connect phone to computer with USB cable

# 3. On phone, tap "Allow" when prompted for USB debugging

# 4. Verify connection:
flutter devices
# You should see your device listed
```

---

## 🚀 STEP 5: Verify Everything (2 min)

```bash
# Run Flutter Doctor to check setup:
flutter doctor

# Expected output:
# [✓] Flutter (Channel stable, 3.x.x)
# [✓] Android toolchain
# [✓] Chrome - develop for the web
# [✓] Visual Studio Code
# [✓] Connected device
# [✓] Network resources
```

### If you see ❌ or ⚠️:

```bash
# For Android licenses:
flutter doctor --android-licenses

# For cmdline-tools:
# Open Android Studio → SDK Manager → SDK Tools
# Check "Android SDK Command-line Tools" → Apply

# Then run again:
flutter doctor
```

---

## 🚀 STEP 6: Run Your App! (2-3 min)

```bash
# 1. Navigate to project folder
cd b:\Andriod_APP

# 2. Install dependencies
flutter pub get

# 3. Check devices
flutter devices

# 4. Run the app!
flutter run

# Wait 30-60 seconds for first build...
# App will open on your device/emulator!
```

---

## 🎯 COMPLETE COMMAND SEQUENCE

### Copy all these commands (run one by one):

```bash
# Step 1: Navigate to project
cd b:\Andriod_APP

# Step 2: Clean (if needed)
flutter clean

# Step 3: Get dependencies
flutter pub get

# Step 4: Check devices
flutter devices

# Step 5: Run app
flutter run
```

---

## ⏱️ TIME BREAKDOWN

```
✓ Flutter SDK Installation:     15-30 minutes
✓ Android Studio Installation:  20-40 minutes
✓ VS Code Installation:          5 minutes
✓ Device Setup:                  5-10 minutes
✓ Verification:                  2 minutes
✓ First App Run:                 2-3 minutes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 TOTAL TIME:                   49-90 minutes
```

---

## 🎯 MINIMAL REQUIREMENTS

### To run this specific app:

```
✅ Flutter SDK 3.0+ (Essential)
✅ Android Studio (Essential for Android)
✅ VS Code (Recommended) OR Android Studio IDE
✅ One Android Device (Physical or Emulator)
❌ Firebase (NOT required - app has dummy data)
❌ Xcode (NOT required - unless building for iOS)
```

---

## 💾 DISK SPACE REQUIREMENTS

```
Flutter SDK:              ~2 GB
Android Studio:           ~1 GB
Android SDK:              ~5 GB
Android Emulator:         ~3 GB
VS Code:                  ~100 MB
Project Dependencies:     ~500 MB
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL:                    ~11-12 GB
```

---

## 🔥 TROUBLESHOOTING COMMON ISSUES

### Issue 1: "flutter: command not found"
```bash
# Solution: Restart terminal after adding to PATH
# Or manually add PATH in current session:

# Windows CMD:
set PATH=%PATH%;C:\flutter\bin

# Windows PowerShell:
$env:Path += ";C:\flutter\bin"

# Mac/Linux:
export PATH="$PATH:$HOME/flutter/bin"
```

### Issue 2: "No devices found"
```bash
# Solution: Start emulator or connect phone

# Check if emulator is running:
flutter devices

# If empty, start emulator from Android Studio
# Or connect phone with USB debugging enabled
```

### Issue 3: "Android license not accepted"
```bash
# Solution: Accept all licenses
flutter doctor --android-licenses
# Type 'y' for all
```

### Issue 4: "Build failed"
```bash
# Solution: Clean and rebuild
cd b:\Andriod_APP
flutter clean
flutter pub get
flutter pub cache repair
flutter run
```

### Issue 5: "Packages not found"
```bash
# Solution: Get dependencies
flutter pub get

# If still fails:
flutter clean
flutter pub cache repair
flutter pub get
```

---

## 🎯 VERIFICATION COMMANDS

### Run these to verify setup:

```bash
# 1. Flutter version
flutter --version

# 2. Complete health check
flutter doctor -v

# 3. List connected devices
flutter devices

# 4. Check Dart version
dart --version

# 5. Check Android tools
flutter doctor --android-licenses
```

---

## 🚀 ALTERNATIVE: Use Online Flutter

### If you can't install locally, try:

**DartPad (Online Flutter Editor)**
- URL: https://dartpad.dev
- No installation needed
- Limited features
- Good for testing code

**Note**: The full app requires local installation for complete functionality.

---

## 📱 RECOMMENDED SETUP FOR THIS APP

### Best Setup:
```
1. Windows 10/11 or macOS 12+
2. Flutter 3.13+ (latest stable)
3. Android Studio 2023+
4. VS Code (latest)
5. Android Emulator (Pixel 5, Android 13)
6. 16 GB RAM (8 GB minimum)
7. SSD (for faster builds)
```

---

## ✅ FINAL CHECKLIST BEFORE RUNNING

```
□ Flutter SDK installed (flutter --version works)
□ Android Studio installed
□ VS Code installed with Flutter extension
□ Android device/emulator available
□ USB debugging enabled (if using phone)
□ Android licenses accepted
□ In project directory (cd b:\Andriod_APP)
□ Dependencies installed (flutter pub get)
```

### If all checked, run:
```bash
flutter run
```

---

## 🎊 SUCCESS!

When you see this, you're done:
```
Launching lib/main.dart on <device> in debug mode...
✓ Built build\app\outputs\flutter-apk\app-debug.apk
Installing build\app\outputs\flutter-apk\app-debug.apk...
Debug service listening on ws://127.0.0.1:xxxxx/xxxxxx/

🎉 App is running!
```

---

## 🆘 STILL NEED HELP?

### Check these docs:
1. `INSTALLATION_GUIDE.md` (detailed guide)
2. `README.md` (complete documentation)
3. `SETUP.md` (setup instructions)

### Or run:
```bash
flutter doctor -v
```
This shows detailed diagnostics.

---

## 🚀 QUICK START COMMANDS (All-in-One)

```bash
# Navigate to project
cd b:\Andriod_APP

# Clean (if needed)
flutter clean

# Get dependencies
flutter pub get

# Run app
flutter run
```

**That's it! Your app should run! 🎉**

---

*Setup Checklist - Village Auto Finder*
*Updated: October 17, 2025*
*Status: ✅ Complete*
