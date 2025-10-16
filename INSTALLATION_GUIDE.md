# 🔧 SYSTEM REQUIREMENTS & SETUP TOOLS

## ✅ What You Need to Run This App

---

## 📋 ESSENTIAL REQUIREMENTS

### 1. **Flutter SDK** (REQUIRED) ⚡
- **Version**: 3.0.0 or higher
- **Download**: https://flutter.dev/docs/get-started/install
- **Size**: ~2 GB
- **Install Time**: 15-30 minutes

#### Installation Steps:
```bash
# Windows
1. Download Flutter SDK from flutter.dev
2. Extract to C:\flutter (or any location)
3. Add to PATH: C:\flutter\bin
4. Run: flutter doctor
```

#### Verify Installation:
```bash
flutter --version
# Should show: Flutter 3.x.x
```

---

### 2. **Dart SDK** (INCLUDED with Flutter) ✅
- Automatically installed with Flutter
- No separate installation needed

---

### 3. **Android Studio** (REQUIRED for Android) 🤖
- **Version**: Latest stable
- **Download**: https://developer.android.com/studio
- **Size**: ~1 GB
- **Install Time**: 20-40 minutes

#### What it provides:
- Android SDK
- Android Emulator
- Build tools
- USB drivers for devices

#### Installation Steps:
```bash
1. Download Android Studio
2. Install with default settings
3. Open Android Studio
4. Tools → SDK Manager
5. Install:
   - Android SDK Platform (latest)
   - Android SDK Build-Tools
   - Android Emulator
```

---

### 4. **Visual Studio Code** (RECOMMENDED) 💻
- **Download**: https://code.visualstudio.com
- **Size**: ~100 MB
- **Install Time**: 5 minutes

#### Required Extensions:
```
- Flutter (by Dart Code)
- Dart (by Dart Code)
```

#### Install Extensions:
```bash
1. Open VS Code
2. Press Ctrl+Shift+X
3. Search "Flutter"
4. Click Install
5. Search "Dart"
6. Click Install
```

**Alternative IDEs:**
- Android Studio (built-in support)
- IntelliJ IDEA

---

### 5. **Git** (RECOMMENDED) 🔀
- **Download**: https://git-scm.com
- **Size**: ~50 MB
- **Install Time**: 5 minutes
- **Purpose**: Version control

---

## 🎯 OPTIONAL TOOLS

### For Firebase (Optional)
1. **Firebase CLI**
   ```bash
   npm install -g firebase-tools
   ```

2. **FlutterFire CLI**
   ```bash
   dart pub global activate flutterfire_cli
   ```

3. **Node.js** (for Firebase CLI)
   - Download: https://nodejs.org
   - Version: 16+ or 18+

---

## 💻 SYSTEM REQUIREMENTS

### Minimum Specifications:
```
OS: Windows 10/11, macOS 10.14+, or Linux
CPU: Intel i3 or equivalent
RAM: 8 GB
Disk Space: 10 GB free
Internet: Required for initial setup
```

### Recommended Specifications:
```
OS: Windows 11, macOS 12+, or Ubuntu 20.04+
CPU: Intel i5/Ryzen 5 or better
RAM: 16 GB
Disk Space: 20 GB free (SSD preferred)
Internet: Broadband for faster downloads
```

---

## 🚀 COMPLETE SETUP GUIDE

### STEP 1: Install Flutter

#### Windows:
```bash
# 1. Download Flutter SDK
Go to: https://flutter.dev/docs/get-started/install/windows

# 2. Extract to C:\flutter

# 3. Add to System PATH
- Open System Properties
- Environment Variables
- Edit PATH
- Add: C:\flutter\bin

# 4. Verify
flutter doctor
```

#### macOS:
```bash
# 1. Download Flutter SDK
Go to: https://flutter.dev/docs/get-started/install/macos

# 2. Extract and move
cd ~/development
unzip ~/Downloads/flutter_macos_xxx.zip

# 3. Add to PATH (add to ~/.zshrc or ~/.bash_profile)
export PATH="$PATH:$HOME/development/flutter/bin"

# 4. Verify
flutter doctor
```

#### Linux:
```bash
# 1. Download Flutter SDK
cd ~
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_xxx.tar.xz

# 2. Extract
tar xf flutter_linux_xxx.tar.xz

# 3. Add to PATH (add to ~/.bashrc)
export PATH="$PATH:$HOME/flutter/bin"

# 4. Verify
flutter doctor
```

---

### STEP 2: Install Android Studio

```bash
# 1. Download from https://developer.android.com/studio

# 2. Install with default settings

# 3. Open Android Studio
   - Complete the setup wizard
   - Install Android SDK
   - Install Android Emulator

# 4. Configure Flutter
flutter config --android-studio-dir="C:\Program Files\Android\Android Studio"
```

---

### STEP 3: Setup Android Device/Emulator

#### Option A: Use Physical Device
```bash
# 1. Enable Developer Options on phone
   - Settings → About Phone
   - Tap "Build Number" 7 times

# 2. Enable USB Debugging
   - Settings → Developer Options
   - Enable "USB Debugging"

# 3. Connect via USB

# 4. Verify
flutter devices
```

#### Option B: Use Android Emulator
```bash
# 1. Open Android Studio
# 2. Tools → AVD Manager
# 3. Create Virtual Device
# 4. Select device (e.g., Pixel 5)
# 5. Select system image (e.g., Android 13)
# 6. Click Finish
# 7. Start emulator

# 8. Verify
flutter devices
```

---

### STEP 4: Install VS Code Extensions

```bash
# 1. Open VS Code

# 2. Install Flutter extension
Ctrl+Shift+X → Search "Flutter" → Install

# 3. Install Dart extension
Search "Dart" → Install

# 4. Restart VS Code
```

---

### STEP 5: Verify Setup

```bash
flutter doctor
```

Expected output:
```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.x.x)
[✓] Android toolchain - develop for Android devices
[✓] Chrome - develop for the web
[✓] Visual Studio Code (version x.x)
[✓] Connected device (1 available)
[✓] Network resources

• No issues found!
```

---

## 🔥 RUN THE APP - DETAILED STEPS

### Method 1: Using Terminal/CMD

```bash
# Step 1: Navigate to project
cd b:\Andriod_APP

# Step 2: Install dependencies
flutter pub get

# Step 3: Check connected devices
flutter devices

# Step 4: Run app
flutter run

# OR specify device
flutter run -d <device-id>
```

---

### Method 2: Using VS Code

```bash
# Step 1: Open project
File → Open Folder → Select b:\Andriod_APP

# Step 2: Select device
Bottom right corner → Select device

# Step 3: Run
Press F5 (or Run → Start Debugging)
```

---

### Method 3: Using Android Studio

```bash
# Step 1: Open project
File → Open → Select b:\Andriod_APP

# Step 2: Wait for indexing

# Step 3: Select device
Top toolbar → Device dropdown

# Step 4: Run
Click green Play button (or Shift+F10)
```

---

### Method 4: Using Batch Files (Windows)

```bash
# Step 1: Open project folder
Navigate to b:\Andriod_APP

# Step 2: Run setup
Double-click: setup.bat

# Step 3: Run app
Double-click: run.bat
```

---

## 🐛 TROUBLESHOOTING

### Issue 1: "Flutter not recognized"
```bash
# Solution: Add Flutter to PATH
# Windows:
1. Search "Environment Variables"
2. Edit PATH
3. Add: C:\flutter\bin
4. Restart terminal
```

### Issue 2: "Android licenses not accepted"
```bash
# Solution: Accept licenses
flutter doctor --android-licenses
# Type 'y' for all
```

### Issue 3: "No devices found"
```bash
# Solution 1: Start emulator
# Android Studio → AVD Manager → Start emulator

# Solution 2: Connect physical device
# Enable USB debugging on phone

# Solution 3: Check connection
flutter devices
adb devices
```

### Issue 4: "cmdline-tools not found"
```bash
# Solution: Install Android SDK Command-line Tools
# Android Studio → SDK Manager → SDK Tools
# Check "Android SDK Command-line Tools"
# Click Apply
```

### Issue 5: "Gradle build failed"
```bash
# Solution: Clean and rebuild
cd b:\Andriod_APP
flutter clean
flutter pub get
flutter run
```

### Issue 6: "Package not found"
```bash
# Solution: Get dependencies
flutter pub get

# If still fails:
flutter clean
flutter pub cache repair
flutter pub get
```

---

## 📱 DEVICE OPTIONS

### Option 1: Physical Android Device (FASTEST)
```
✅ Best performance
✅ Real device testing
✅ Touch/sensor testing
❌ Requires USB cable
❌ Need to enable developer mode
```

### Option 2: Android Emulator (EASY)
```
✅ No physical device needed
✅ Multiple device sizes
✅ Easy screenshots
❌ Slower performance
❌ Uses more RAM
```

### Option 3: Chrome (Web) (QUICK)
```bash
# Enable web support
flutter config --enable-web

# Run on Chrome
flutter run -d chrome
```
```
✅ Fastest startup
✅ No device needed
✅ Easy debugging
❌ Limited features (no phone calls)
❌ Different UI behavior
```

---

## 🎯 RECOMMENDED SETUP FOR THIS PROJECT

### Best Setup:
```
1. ✅ Flutter SDK (3.13+ or latest)
2. ✅ Android Studio (latest)
3. ✅ VS Code with Flutter extension
4. ✅ Android Emulator (Pixel 5, Android 13)
5. ⚠️ Firebase (Optional - app works without it)
```

### Minimum Working Setup:
```
1. ✅ Flutter SDK
2. ✅ VS Code with Flutter extension
3. ✅ Physical Android phone with USB debugging
```

---

## ⏱️ TOTAL SETUP TIME

### First-time Setup:
```
Flutter SDK: 15-30 minutes
Android Studio: 20-40 minutes
VS Code: 5 minutes
Configuration: 10-20 minutes
---
Total: 50-95 minutes (1-1.5 hours)
```

### If Already Installed:
```
Open project: 1 minute
Install dependencies: 2-5 minutes
Run app: 1-2 minutes
---
Total: 4-8 minutes
```

---

## ✅ FINAL CHECKLIST

Before running, verify:

```bash
# 1. Flutter installed
flutter --version

# 2. Doctor check passed
flutter doctor

# 3. Device connected
flutter devices

# 4. In project directory
cd b:\Andriod_APP

# 5. Dependencies installed
flutter pub get

# 6. Ready to run
flutter run
```

---

## 🚀 QUICK START COMMANDS

```bash
# Complete setup in one go:
cd b:\Andriod_APP
flutter pub get
flutter devices
flutter run
```

---

## 📚 HELPFUL RESOURCES

### Official Documentation:
- Flutter: https://flutter.dev/docs
- Dart: https://dart.dev/guides
- Android Studio: https://developer.android.com

### Video Tutorials:
- Flutter Installation: https://www.youtube.com/flutterdev
- VS Code Setup: https://code.visualstudio.com/docs

### Community:
- Flutter Discord: https://discord.gg/flutter
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter

---

## 🎯 SUMMARY

### What You Need:
1. ✅ **Flutter SDK** (Essential)
2. ✅ **Android Studio** (For Android development)
3. ✅ **VS Code** (Recommended IDE)
4. ✅ **Android Device/Emulator** (To run the app)
5. ⚠️ **Firebase** (Optional - for cloud features)

### Total Size: ~3-4 GB
### Total Time: 1-1.5 hours (first time)

### After Setup:
```bash
cd b:\Andriod_APP
flutter pub get
flutter run
```

**That's it! Your app will run! 🚀**

---

*Last Updated: October 17, 2025*
*Status: ✅ Complete Guide*
