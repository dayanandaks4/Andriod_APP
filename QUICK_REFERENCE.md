# 🚀 Quick Reference Guide

## 🎯 Run the App (3 Steps)

```bash
# Step 1: Navigate to project
cd b:\Andriod_APP

# Step 2: Get dependencies
flutter pub get

# Step 3: Run app
flutter run
```

**That's it! The app works with dummy data immediately.**

---

## 🔐 Login Credentials

**Admin Panel:**
- Username: `admin`
- Password: `admin123`

---

## 📱 App Navigation

### User Flow
```
Splash Screen (3s)
    ↓
Home Screen
    ├─→ Search drivers
    ├─→ Filter by stage
    ├─→ Call/WhatsApp driver
    ├─→ Emergency button → Emergency Screen
    ├─→ Language toggle (EN ↔️ ಕನ್)
    ├─→ Theme toggle (☀️ ↔️ 🌙)
    └─→ Admin icon → Login Screen
```

### Admin Flow
```
Login Screen (admin/admin123)
    ↓
Admin Dashboard
    ├─→ Manage Drivers Tab
    │   ├─→ View all drivers
    │   ├─→ Add driver (FAB)
    │   ├─→ Edit driver
    │   └─→ Delete driver
    ├─→ Manage Stages Tab
    │   ├─→ View all stages
    │   ├─→ Add stage (FAB)
    │   ├─→ Edit stage
    │   └─→ Delete stage
    └─→ Emergency Management Tab
        └─→ View emergency drivers
```

---

## 📂 Key Files

### Models
- `lib/models/driver_model.dart` - Driver data structure
- `lib/models/stage_model.dart` - Stage data structure

### Views (Screens)
- `lib/views/splash_screen.dart` - App launch screen
- `lib/views/home_screen.dart` - Main user screen
- `lib/views/emergency_screen.dart` - Emergency drivers
- `lib/views/login_screen.dart` - Admin login
- `lib/views/admin_dashboard.dart` - Admin panel
- `lib/views/add_driver_screen.dart` - Add/Edit driver
- `lib/views/add_stage_screen.dart` - Add/Edit stage

### ViewModels (Logic)
- `lib/viewmodels/home_viewmodel.dart` - Home screen logic
- `lib/viewmodels/admin_viewmodel.dart` - Admin operations
- `lib/viewmodels/auth_viewmodel.dart` - Authentication

### Services
- `lib/services/firebase_service.dart` - Firestore operations
- `lib/services/local_storage_service.dart` - Offline caching

### Providers
- `lib/providers/theme_provider.dart` - Light/Dark theme
- `lib/providers/localization_provider.dart` - EN/KN language

### Widgets
- `lib/widgets/driver_card_widget.dart` - Driver card UI

### Assets
- `assets/localization/en.json` - English translations
- `assets/localization/kn.json` - Kannada translations

---

## 🎨 Customization Quick Tips

### Change App Name
Edit `pubspec.yaml`:
```yaml
name: your_app_name
```

### Change Theme Colors
Edit `lib/providers/theme_provider.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue,  // Change this!
),
```

### Add More Dummy Data
Edit `lib/viewmodels/home_viewmodel.dart` → `_loadDummyData()` method

### Change Admin Credentials
Edit `lib/viewmodels/auth_viewmodel.dart`:
```dart
static const String _adminUsername = 'yourusername';
static const String _adminPassword = 'yourpassword';
```

---

## 🔧 Common Commands

```bash
# Install dependencies
flutter pub get

# Run app (debug mode)
flutter run

# Run app (release mode)
flutter run --release

# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release

# Clean build
flutter clean

# Check Flutter setup
flutter doctor

# Generate Hive adapters (if needed)
flutter pub run build_runner build

# Fix build issues
flutter pub run build_runner build --delete-conflicting-outputs

# Check for updates
flutter pub outdated

# Upgrade packages
flutter pub upgrade
```

---

## 🐛 Quick Troubleshooting

### ❌ "Package not found"
```bash
flutter pub get
```

### ❌ "Cannot resolve import"
```bash
flutter clean
flutter pub get
```

### ❌ "Gradle build failed" (Android)
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### ❌ "Assets not found"
Check `pubspec.yaml` has:
```yaml
flutter:
  assets:
    - assets/localization/
```

### ❌ "Firebase not configured"
**Normal!** The app works without Firebase using dummy data.

---

## 📊 Dummy Data Included

### 8 Drivers
1. Raju Kumar - Main Market (Emergency)
2. Manjunath - Main Market
3. Suresh Patil - Bus Stand (Emergency)
4. Krishna - Bus Stand
5. Ganesh Naik - Temple Road (Emergency)
6. Ramesh - Temple Road
7. Prakash Gowda - Main Market
8. Vijay Kumar - School Area (Emergency)

### 4 Stages
1. Main Market (ಮುಖ್ಯ ಮಾರುಕಟ್ಟೆ)
2. Bus Stand (ಬಸ್ ನಿಲ್ದಾಣ)
3. Temple Road (ದೇವಸ್ಥಾನ ರಸ್ತೆ)
4. School Area (ಶಾಲಾ ಪ್ರದೇಶ)

---

## 📱 Build for Production

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Google Play)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (Mac only)
```bash
flutter build ios --release
```

---

## 📚 Documentation Files

- **README.md** - Complete project documentation
- **SETUP.md** - Step-by-step setup guide
- **PROJECT_SUMMARY.md** - What's been created
- **QUICK_REFERENCE.md** - This file!

---

## 🎯 Feature Checklist

### User Features
- ✅ View drivers by stage
- ✅ Search drivers
- ✅ Filter by stage
- ✅ Call driver directly
- ✅ WhatsApp driver
- ✅ Emergency drivers list
- ✅ Language toggle (EN/KN)
- ✅ Theme toggle (Light/Dark)
- ✅ Offline support

### Admin Features
- ✅ Admin login
- ✅ View all drivers
- ✅ Add new driver
- ✅ Edit driver
- ✅ Delete driver
- ✅ View all stages
- ✅ Add new stage
- ✅ Edit stage
- ✅ Delete stage
- ✅ Toggle emergency status

---

## 💡 Pro Tips

1. **Test offline mode**: Turn off internet and see cached data
2. **Try Kannada**: Tap "ಕನ್" to see Kannada UI
3. **Dark mode**: Tap moon icon for dark theme
4. **Quick filter**: Use stage chips instead of search
5. **Admin panel**: All CRUD operations work with dummy data
6. **Emergency badge**: Red badge shows on emergency drivers

---

## 🚀 You're All Set!

Run the app:
```bash
cd b:\Andriod_APP
flutter pub get
flutter run
```

**Enjoy! 🎉**
