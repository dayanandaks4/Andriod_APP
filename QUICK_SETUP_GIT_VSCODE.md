# 🚀 QUICK SETUP - You Have Git & VS Code

## ✅ What You Already Have
- ✅ Git installed
- ✅ VS Code installed

## 🎯 What You Still Need (2 Things)

---

## STEP 1: Install Flutter SDK (15-20 minutes)

### Windows Users:

```bash
# 1. Download Flutter
# Go to: https://docs.flutter.dev/get-started/install/windows
# Click "flutter_windows_3.x.x-stable.zip" to download

# 2. Extract the ZIP file
# Right-click the downloaded file → Extract All
# Extract to: C:\flutter
# (You should have C:\flutter\bin folder)

# 3. Add Flutter to PATH
# Press Windows key
# Type: "environment"
# Click "Edit the system environment variables"
# Click "Environment Variables" button
# Under "User variables", find "Path"
# Click "Edit"
# Click "New"
# Type: C:\flutter\bin
# Click "OK" → "OK" → "OK"

# 4. Open NEW Command Prompt (important - must be new!)
# Press Windows key + R
# Type: cmd
# Press Enter

# 5. Verify Flutter installation
flutter --version
# Should show: Flutter 3.x.x

# 6. Run Flutter Doctor
flutter doctor
```

### macOS Users:

```bash
# 1. Open Terminal (Cmd + Space, type "terminal")

# 2. Download Flutter
cd ~/Downloads
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

# 3. Extract and move Flutter
cd ~
unzip ~/Downloads/flutter_macos_*-stable.zip
sudo mv flutter /usr/local/

# 4. Add to PATH (choose your shell)
# For zsh (default on newer macOS):
echo 'export PATH="$PATH:/usr/local/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# For bash:
echo 'export PATH="$PATH:/usr/local/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 5. Verify
flutter --version

# 6. Run Flutter Doctor
flutter doctor
```

### Linux (Ubuntu/Debian) Users:

```bash
# 1. Open Terminal

# 2. Install required dependencies
sudo apt-get update
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa

# 3. Download Flutter
cd ~
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.0-stable.tar.xz

# 4. Extract Flutter
tar xf flutter_linux_*-stable.tar.xz

# 5. Add to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 6. Verify
flutter --version

# 7. Run Flutter Doctor
flutter doctor
```

---

## STEP 2: Install Android Studio (20-30 minutes)

### All Platforms:

```bash
# 1. Download Android Studio
# Windows: https://developer.android.com/studio
# macOS: https://developer.android.com/studio
# Linux: https://developer.android.com/studio

# 2. Install Android Studio
# - Run the installer
# - Click "Next" through all steps (use default settings)
# - Wait for installation (takes 10-15 minutes)

# 3. First Launch Setup
# - Open Android Studio
# - "Import Android Studio settings?" → Don't import (click OK)
# - Setup Wizard appears
# - Choose "Standard" installation type
# - Click "Next" → "Next" → "Finish"
# - Wait for downloads (Android SDK, etc.) - takes 10-15 minutes

# 4. After installation completes, close Android Studio

# 5. Accept Android Licenses
# Open Command Prompt/Terminal and run:
flutter doctor --android-licenses
# Type 'y' and press Enter for EACH license (about 7 times)

# 6. Verify everything
flutter doctor
```

---

## STEP 3: Setup VS Code for Flutter (2 minutes)

### You already have VS Code, just need extensions:

```bash
# 1. Open VS Code

# 2. Install Flutter Extension
# - Press Ctrl+Shift+X (Windows/Linux) or Cmd+Shift+X (Mac)
# - Type: Flutter
# - Click "Install" on the "Flutter" extension by Dart Code
# - Dart extension will auto-install

# 3. Reload VS Code
# - Press Ctrl+Shift+P (Windows/Linux) or Cmd+Shift+P (Mac)
# - Type: Reload Window
# - Press Enter

# Done! VS Code is now ready for Flutter
```

---

## STEP 4: Setup Android Device (5-10 minutes)

### Option A: Use Android Emulator (Recommended for beginners)

```bash
# 1. Open Android Studio

# 2. Click "More Actions" dropdown
# (or if you see a project, go to: Tools → Device Manager)

# 3. Click "Virtual Device Manager" or "Device Manager"

# 4. Click "Create Device" (or "+" icon)

# 5. Select Hardware
# - Category: Phone
# - Select: Pixel 5 (or any recent Pixel)
# - Click "Next"

# 6. Select System Image
# - Click on "Tiramisu" (API 33, Android 13) or latest
# - If not downloaded, click "Download" next to it
# - Wait for download (takes 2-3 minutes)
# - Click "Next"

# 7. Verify Configuration
# - Give it a name (or keep default)
# - Click "Finish"

# 8. Start the Emulator
# - Click the green Play ▶️ button next to your device
# - Wait for emulator to boot (takes 1-2 minutes first time)
# - You'll see an Android phone screen

# 9. Verify device is detected
# Open terminal and run:
flutter devices
# Should show: emulator-5554 • sdk gphone64 x86 64 (mobile)
```

### Option B: Use Physical Android Phone (If you have one)

```bash
# 1. Enable Developer Options on your phone
# - Open Settings on your Android phone
# - Scroll to "About Phone" (or "About Device")
# - Tap "Software Information" (on some phones)
# - Find "Build Number"
# - Tap "Build Number" 7 times rapidly
# - You'll see: "You are now a developer!"

# 2. Enable USB Debugging
# - Go back to Settings
# - Tap "Developer Options" (or "System" → "Developer Options")
# - Toggle "USB Debugging" to ON
# - Tap "OK" when prompted

# 3. Connect phone to computer
# - Use USB cable
# - On phone, if prompted "Allow USB debugging?" → Tap "Allow"

# 4. Verify connection
flutter devices
# Should show your phone model
```

---

## STEP 5: Verify Complete Setup (2 minutes)

```bash
# Run Flutter Doctor
flutter doctor

# ✅ You should see (all checkmarks):
# [✓] Flutter (Channel stable, 3.x.x)
# [✓] Android toolchain - develop for Android devices
# [✓] Chrome - develop for the web (optional)
# [✓] Visual Studio Code (version x.x)
# [✓] Connected device (1 available)
# [✓] Network resources

# If you see any [!] or [✗]:
# - Read the message
# - Usually: flutter doctor --android-licenses fixes most issues
```

---

## STEP 6: RUN YOUR APP! (2-3 minutes)

### Using VS Code (Easiest):

```bash
# 1. Open VS Code

# 2. Open your project folder
# - File → Open Folder
# - Navigate to: b:\Andriod_APP
# - Click "Select Folder"

# 3. Wait for VS Code to load (5-10 seconds)
# - You'll see "Getting packages..." at bottom
# - Wait for it to complete

# 4. Select Device
# - Look at bottom-right corner of VS Code
# - You'll see device name (like "Android SDK" or "Pixel 5")
# - If not, click the device selector and choose your device

# 5. Run the app
# - Press F5
# OR
# - Click "Run" → "Start Debugging"
# OR
# - Press Ctrl+Shift+D → Click green Play button

# 6. Wait for app to build (30-60 seconds first time)
# - You'll see build progress in terminal below
# - App will automatically open on device/emulator

# 7. SUCCESS! 🎉
# - You'll see the splash screen for 3 seconds
# - Then the home screen with 8 drivers
```

### Using Terminal/Command Prompt:

```bash
# 1. Open terminal/command prompt

# 2. Navigate to project
cd b:\Andriod_APP

# 3. Install dependencies
flutter pub get

# 4. Check devices
flutter devices

# 5. Run app
flutter run

# Wait 30-60 seconds...
# App opens on your device! 🎉
```

---

## ✅ SUCCESS CHECKLIST

After setup, you should be able to:

```bash
☐ Run: flutter --version (shows version)
☐ Run: flutter doctor (all checkmarks)
☐ Run: flutter devices (shows at least 1 device)
☐ Open VS Code with Flutter extension
☐ See device name in VS Code bottom-right
☐ Press F5 in VS Code to run app
☐ App opens on device/emulator
```

---

## ⏱️ TOTAL TIME BREAKDOWN

```
✅ Git - Already installed (0 min)
✅ VS Code - Already installed (0 min)
⏳ Flutter SDK: 15-20 minutes
⏳ Android Studio: 20-30 minutes
⏳ VS Code Extensions: 2 minutes
⏳ Device Setup: 5-10 minutes
⏳ Verification: 2 minutes
⏳ First Run: 2-3 minutes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 TOTAL: 46-67 minutes (less than 1 hour!)
```

---

## 🔥 QUICK COMMANDS SUMMARY

```bash
# After installing Flutter and Android Studio:

# 1. Accept licenses
flutter doctor --android-licenses

# 2. Verify setup
flutter doctor

# 3. Navigate to project
cd b:\Andriod_APP

# 4. Install dependencies
flutter pub get

# 5. Check devices
flutter devices

# 6. Run app
flutter run
```

---

## 🐛 TROUBLESHOOTING

### Issue 1: "flutter: command not found" after installation
```bash
# Solution: Close and reopen terminal/command prompt
# PATH changes only apply to NEW terminal windows
```

### Issue 2: Flutter doctor shows Android license errors
```bash
# Solution:
flutter doctor --android-licenses
# Type 'y' for each license
```

### Issue 3: No devices found
```bash
# Solution A: Start emulator
# - Open Android Studio
# - Device Manager
# - Click Play button

# Solution B: Connect phone
# - Enable USB debugging
# - Connect with cable
# - Allow USB debugging on phone
```

### Issue 4: VS Code doesn't see Flutter
```bash
# Solution: Restart VS Code after installing Flutter
# 1. Close VS Code completely
# 2. Open new terminal
# 3. Run: code .
# 4. Flutter extension should work now
```

---

## 💡 PRO TIPS

### Tip 1: Use Windows batch files (after setup)
```bash
# Just double-click these files in b:\Andriod_APP:
setup.bat - Installs dependencies
run.bat - Runs the app
build.bat - Builds APK
```

### Tip 2: Use VS Code integrated terminal
```bash
# In VS Code:
# View → Terminal (or Ctrl+`)
# Run commands directly in VS Code
```

### Tip 3: Hot Reload during development
```bash
# While app is running in VS Code:
# Make code changes
# Press Ctrl+S (save)
# Changes appear instantly in app (1-2 seconds)
```

### Tip 4: Keep emulator running
```bash
# Don't close emulator between runs
# Next runs will be much faster (5-10 seconds)
```

---

## 📚 HELPFUL LINKS

### Downloads:
- Flutter: https://docs.flutter.dev/get-started/install
- Android Studio: https://developer.android.com/studio

### Documentation:
- Flutter Docs: https://docs.flutter.dev
- Your Project Docs: See START_HERE.md, INSTALLATION_GUIDE.md

---

## 🎯 WHAT TO DO NOW

### Right Now (40-50 minutes):
1. Install Flutter SDK (15-20 min)
2. Install Android Studio (20-30 min)
3. Setup VS Code extensions (2 min)
4. Setup Android device/emulator (5-10 min)
5. Verify with `flutter doctor` (2 min)

### Then (2-3 minutes):
```bash
cd b:\Andriod_APP
flutter pub get
flutter run
```

### After App Runs:
- Explore the app
- Try search and filters
- Switch language (EN ↔️ ಕನ್)
- Toggle theme (Light ↔️ Dark)
- Login to admin (admin/admin123)

---

## ✅ YOU'RE ALMOST THERE!

Since you already have **Git** and **VS Code**, you're **50% done**!

Just install **Flutter** and **Android Studio**, then run the app!

---

## 🚀 NEXT STEPS

```bash
# Step 1: Install Flutter (15-20 min)
# Download from flutter.dev

# Step 2: Install Android Studio (20-30 min)
# Download from developer.android.com/studio

# Step 3: Setup device (5-10 min)
# Create emulator OR connect phone

# Step 4: Run app! (2-3 min)
cd b:\Andriod_APP
flutter pub get
flutter run
```

**Total Time: ~50 minutes, then your app runs! 🎉**

---

*Quick Setup Guide for Users with Git & VS Code*
*Last Updated: October 17, 2025*
*Estimated Time: 40-50 minutes*
