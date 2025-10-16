# 🎯 SETUP GUIDE - For Git Bash + VS Code Users

## ✅ What You Already Have
- ✅ **Git** (via Git Bash)
- ✅ **GitHub** (account)
- ✅ **VS Code** (code editor)

**You're 60% done! 🎉**

---

## 🎯 What You Still Need (2 Things)

### 1️⃣ Flutter SDK (15-20 minutes)
### 2️⃣ Android Studio (20-30 minutes)

**Total Time: ~40-50 minutes**

---

## 🚀 SETUP USING GIT BASH

### STEP 1: Verify Git is Installed (1 minute)

```bash
# Open Git Bash (Right-click desktop → Git Bash Here)

# Check Git version
git --version
# Should show: git version 2.x.x

# ✅ If you see a version number, you have Git!
```

---

### STEP 2: Install Flutter SDK (15-20 minutes)

#### For Windows (Using Git Bash):

```bash
# 1. Download Flutter SDK
# Go to: https://docs.flutter.dev/get-started/install/windows
# Download: flutter_windows_3.x.x-stable.zip

# 2. Extract Flutter
# - Open Windows Explorer
# - Navigate to Downloads folder
# - Right-click flutter_windows_xxx.zip
# - Extract All
# - Extract to: C:\flutter
# - You should have: C:\flutter\bin folder

# 3. Add Flutter to PATH (IMPORTANT!)
# Method A - Using Windows Settings:
# - Press Windows key
# - Type: "environment"
# - Click "Edit the system environment variables"
# - Click "Environment Variables" button
# - Under "User variables", find "Path"
# - Click "Edit"
# - Click "New"
# - Type: C:\flutter\bin
# - Click OK → OK → OK

# Method B - Using Git Bash (temporary for current session):
export PATH="$PATH:/c/flutter/bin"

# 4. Verify Flutter installation
# Close Git Bash and open NEW Git Bash (important!)
flutter --version
# Should show: Flutter 3.x.x

# 5. Check Flutter setup
flutter doctor
```

#### For macOS (Using Terminal/Git Bash):

```bash
# Open Terminal or Git Bash

# 1. Download Flutter
cd ~/Downloads
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

# 2. Extract and move
cd ~
unzip ~/Downloads/flutter_macos_*-stable.zip
sudo mv flutter /usr/local/

# 3. Add to PATH
# For zsh (default on newer macOS):
echo 'export PATH="$PATH:/usr/local/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# For bash:
echo 'export PATH="$PATH:/usr/local/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 4. Verify
flutter --version

# 5. Check setup
flutter doctor
```

#### For Linux (Using Git Bash/Terminal):

```bash
# Open Terminal or Git Bash

# 1. Install dependencies
sudo apt-get update
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa

# 2. Download Flutter
cd ~
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.0-stable.tar.xz

# 3. Extract
tar xf flutter_linux_*-stable.tar.xz

# 4. Add to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 5. Verify
flutter --version

# 6. Check setup
flutter doctor
```

---

### STEP 3: Install Android Studio (20-30 minutes)

```bash
# 1. Download Android Studio
# Windows: https://developer.android.com/studio
# macOS: https://developer.android.com/studio  
# Linux: https://developer.android.com/studio

# 2. Install Android Studio
# - Run the installer/dmg/tar.gz
# - Use DEFAULT settings (click Next/Continue)
# - Wait for installation (~10-15 minutes)

# 3. First Launch Setup
# - Open Android Studio
# - Setup Wizard appears
# - Choose "Standard" installation
# - Click Next → Next → Finish
# - Wait for downloads (~10-15 minutes)
#   (Android SDK, Build-Tools, Emulator)

# 4. Accept Android Licenses
# Open Git Bash and run:
flutter doctor --android-licenses
# Type 'y' and press Enter for EACH license (~7 times)

# 5. Verify everything
flutter doctor
# Should show checkmarks for Android toolchain
```

---

### STEP 4: Setup VS Code Flutter Extension (2 minutes)

```bash
# 1. Open VS Code

# 2. Install Flutter Extension
# - Press Ctrl+Shift+X (or Cmd+Shift+X on Mac)
# - Type: Flutter
# - Click Install on "Flutter" by Dart Code
# - Dart extension will auto-install

# 3. Reload VS Code
# - Press Ctrl+Shift+P (or Cmd+Shift+P on Mac)
# - Type: Reload Window
# - Press Enter
```

---

### STEP 5: Setup Android Device (5-10 minutes)

#### Option A: Use Android Emulator (Recommended)

```bash
# 1. Open Android Studio

# 2. Open Device Manager
# - Click "More Actions" dropdown (3 dots)
# OR
# - Tools → Device Manager (if project is open)

# 3. Create Virtual Device
# - Click "Create Device" (or + icon)
# - Category: Phone
# - Select: Pixel 5 or Pixel 7
# - Click Next

# 4. Download System Image
# - Select "Tiramisu" (API 33, Android 13) or latest
# - Click "Download" if not downloaded
# - Wait (~2-3 minutes)
# - Click Next

# 5. Finish Setup
# - Keep default settings
# - Click Finish

# 6. Start Emulator
# - Click green Play ▶️ button
# - Wait for boot (~1-2 minutes first time)

# 7. Verify in Git Bash
flutter devices
# Should show: emulator-5554 • sdk gphone64...
```

#### Option B: Use Physical Android Phone

```bash
# 1. Enable Developer Mode on Phone
# - Settings → About Phone
# - Tap "Build Number" 7 times
# - See "You are now a developer!"

# 2. Enable USB Debugging
# - Settings → Developer Options
# - Toggle "USB Debugging" ON
# - Tap OK

# 3. Connect Phone
# - Use USB cable
# - Allow USB debugging on phone (tap Allow)

# 4. Verify in Git Bash
flutter devices
# Should show your phone model
```

---

### STEP 6: Verify Complete Setup (2 minutes)

```bash
# Open Git Bash

# Run Flutter Doctor
flutter doctor -v

# ✅ Expected (all checkmarks):
# [✓] Flutter (Channel stable, 3.x.x)
# [✓] Android toolchain - develop for Android devices
# [✓] Chrome - develop for the web
# [✓] Visual Studio Code
# [✓] Connected device
# [✓] Network resources

# If any [!] or [✗], read the message and fix
```

---

### STEP 7: RUN YOUR APP! (Using Git Bash) 🎉

```bash
# Open Git Bash

# 1. Navigate to your project
cd /b/Andriod_APP
# or on Mac/Linux: cd ~/path/to/Andriod_APP

# 2. Install dependencies
flutter pub get

# 3. Check devices
flutter devices
# Should show at least 1 device

# 4. Run the app!
flutter run

# Wait 30-60 seconds for first build...
# App will open on your device/emulator!

# 🎉 SUCCESS! You'll see:
# - Splash screen (3 seconds)
# - Home screen with 8 drivers
```

---

## 🎯 ALTERNATIVE: Run from VS Code

```bash
# 1. Open VS Code

# 2. Open project folder
# - File → Open Folder
# - Select: b:\Andriod_APP

# 3. Select device
# - Look at bottom-right corner
# - Click device name to select

# 4. Run app
# - Press F5
# OR
# - Run → Start Debugging

# App builds and launches automatically!
```

---

## 🔥 ALL COMMANDS IN ONE PLACE

```bash
# After installing Flutter & Android Studio:

# 1. Open Git Bash

# 2. Accept licenses
flutter doctor --android-licenses

# 3. Verify setup
flutter doctor

# 4. Navigate to project
cd /b/Andriod_APP

# 5. Install dependencies
flutter pub get

# 6. Check devices
flutter devices

# 7. Run app
flutter run
```

---

## ⏱️ TIME BREAKDOWN

```
✅ Git (via Git Bash) - Already installed (0 min)
✅ GitHub - Already have account (0 min)
✅ VS Code - Already installed (0 min)
⏳ Flutter SDK: 15-20 minutes
⏳ Android Studio: 20-30 minutes
⏳ VS Code Extensions: 2 minutes
⏳ Device Setup: 5-10 minutes
⏳ Verification: 2 minutes
⏳ First Run: 2-3 minutes
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 TOTAL: 46-67 minutes
```

---

## 💡 GIT BASH TIPS

### Tip 1: Navigation in Git Bash
```bash
# Windows paths in Git Bash use forward slashes:
cd /c/flutter/bin              # = C:\flutter\bin
cd /b/Andriod_APP              # = b:\Andriod_APP

# Or use Windows-style with escape:
cd "C:\\flutter\\bin"
```

### Tip 2: Open current folder in VS Code from Git Bash
```bash
# Navigate to project
cd /b/Andriod_APP

# Open in VS Code
code .
```

### Tip 3: Run commands from VS Code terminal
```bash
# In VS Code:
# View → Terminal (or Ctrl+`)
# You can use Git Bash in VS Code terminal too!
```

### Tip 4: Git Bash vs Command Prompt
```bash
# Git Bash advantages:
✅ Unix-like commands (ls, cat, grep)
✅ Git commands built-in
✅ Better tab completion
✅ Works on Windows, Mac, Linux

# For Flutter, both Git Bash and CMD work fine!
```

---

## 🐛 TROUBLESHOOTING

### Issue 1: "flutter: command not found" in Git Bash
```bash
# Solution 1: Add to PATH permanently (Windows)
# Follow Step 2, Method A above

# Solution 2: Add to Git Bash profile
echo 'export PATH="$PATH:/c/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# Solution 3: Restart Git Bash
# Close and open NEW Git Bash window
```

### Issue 2: Git Bash can't find Windows programs
```bash
# Solution: Use full Windows paths
/c/flutter/bin/flutter doctor
```

### Issue 3: Permission denied in Git Bash
```bash
# Solution: Run as Administrator
# Right-click Git Bash icon → Run as administrator
```

### Issue 4: No devices found
```bash
# Solution: Make sure emulator is running
# Check with:
flutter devices

# If empty:
# - Start Android emulator from Android Studio
# OR
# - Connect phone with USB debugging
```

---

## 🎯 USING GIT FOR VERSION CONTROL (Optional)

```bash
# Since you have Git, you can track changes:

# 1. Initialize Git repository
cd /b/Andriod_APP
git init

# 2. Add all files
git add .

# 3. Make first commit
git commit -m "Initial commit - Village Auto Finder App"

# 4. (Optional) Push to GitHub
# - Create repo on github.com
# - Follow GitHub instructions to push
git remote add origin https://github.com/yourusername/village-auto-finder.git
git branch -M main
git push -u origin main
```

---

## 📚 HELPFUL FILES FOR YOU

Since you use **Git Bash**, these docs are perfect for you:

1. **`YOUR_SETUP_PATH.md`** - Visual setup roadmap
2. **`QUICK_SETUP_GIT_VSCODE.md`** - Detailed guide (works for Git Bash too)
3. **`START_HERE.md`** - After app runs
4. **`QUICK_REFERENCE.md`** - Quick commands

---

## ✅ YOUR CHECKLIST

```
✅ Git installed (via Git Bash)
✅ GitHub account
✅ VS Code installed
⏳ Install Flutter SDK (15-20 min)
⏳ Install Android Studio (20-30 min)
⏳ Add Flutter extension to VS Code (2 min)
⏳ Setup Android device/emulator (5-10 min)
⏳ Run flutter doctor (2 min)
⏳ Run the app! (2-3 min)
```

---

## 🚀 YOUR NEXT STEPS

### Right Now (40-50 minutes):

1. **Download Flutter SDK**
   https://docs.flutter.dev/get-started/install

2. **Download Android Studio**
   https://developer.android.com/studio

3. **Follow this guide** (Step 2-7 above)

4. **Run app in Git Bash:**
   ```bash
   cd /b/Andriod_APP
   flutter pub get
   flutter run
   ```

---

## 🎊 SUMMARY

### What You Have:
- ✅ Git (via Git Bash)
- ✅ GitHub account
- ✅ VS Code

**You're 60% done! 🎉**

### What You Need:
- ⏳ Flutter SDK (20 min)
- ⏳ Android Studio (30 min)

### Then:
```bash
cd /b/Andriod_APP
flutter run
```

**Your app runs! 🚀🚗🏡**

---

*Setup Guide for Git Bash + VS Code Users*
*Last Updated: October 17, 2025*
*Estimated Time: 40-50 minutes*
