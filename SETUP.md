# Village Auto Finder - Setup Guide

## Quick Start (5 minutes)

### 1. Install Flutter Dependencies
```bash
flutter pub get
```

### 2. Run Without Firebase (Dummy Data Mode)
The app includes dummy data and works without Firebase!

```bash
flutter run
```

That's it! The app will run with sample drivers and stages.

---

## Full Setup (with Firebase - 15 minutes)

### Step 1: Install Firebase CLI
```bash
npm install -g firebase-tools
dart pub global activate flutterfire_cli
```

### Step 2: Login to Firebase
```bash
firebase login
```

### Step 3: Create Firebase Project
1. Go to https://console.firebase.google.com
2. Click "Add project"
3. Name it "village-auto-finder"
4. Disable Google Analytics (optional)
5. Create project

### Step 4: Enable Firestore
1. In Firebase Console, go to "Firestore Database"
2. Click "Create database"
3. Start in **test mode** (for development)
4. Choose location (closest to you)

### Step 5: Configure FlutterFire
```bash
flutterfire configure
```
- Select your Firebase project
- Select platforms (Android, iOS)
- This creates `firebase_options.dart`

### Step 6: Enable Firebase in Code
Edit `lib/main.dart` and uncomment line 11:
```dart
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
```

### Step 7: Enable Hive Local Storage
Edit `lib/main.dart` and uncomment line 16:
```dart
await LocalStorageService.init();
```

Edit `lib/services/local_storage_service.dart` and uncomment lines 13-14:
```dart
Hive.registerAdapter(DriverModelAdapter());
Hive.registerAdapter(StageModelAdapter());
```

### Step 8: Run the App
```bash
flutter run
```

---

## Testing Admin Features

1. From home screen, tap the admin icon (top-right)
2. Login with:
   - Username: `admin`
   - Password: `admin123`
3. Navigate through tabs to add drivers and stages

---

## Testing User Features

1. **Search**: Type driver name or stage in search bar
2. **Filter**: Tap stage chips to filter drivers
3. **Call**: Tap "Call Now" button on any driver card
4. **WhatsApp**: Tap "WhatsApp" button (if driver has WhatsApp)
5. **Emergency**: Tap red floating button for emergency drivers
6. **Language**: Tap "EN/ಕನ್" button to switch language
7. **Theme**: Tap sun/moon icon to switch theme

---

## Folder Structure Overview

```
lib/
├── main.dart                    # App entry
├── models/                      # Data structures
├── views/                       # UI screens
├── viewmodels/                  # Business logic
├── providers/                   # State management
├── services/                    # Backend services
└── widgets/                     # Reusable components

assets/
└── localization/               # Translations
```

---

## Common Commands

```bash
# Get dependencies
flutter pub get

# Run app
flutter run

# Build APK
flutter build apk --release

# Generate code (Hive adapters)
flutter pub run build_runner build

# Clean build
flutter clean

# Check for issues
flutter doctor
```

---

## Troubleshooting

### Issue: "Firebase not configured"
**Solution**: The app works fine without Firebase using dummy data. To add Firebase, follow "Full Setup" above.

### Issue: "Hive adapter not found"
**Solution**: The `.g.dart` files are already generated. If issues persist:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: "Cannot launch URL"
**Solution**: Make sure URL launcher permissions are set:
- Android: Check `android/app/src/main/AndroidManifest.xml`
- iOS: Check `ios/Runner/Info.plist`

### Issue: "Assets not found"
**Solution**: Make sure `pubspec.yaml` includes:
```yaml
flutter:
  assets:
    - assets/localization/
```

---

## Next Steps

1. ✅ Run the app with dummy data
2. ✅ Test all features
3. ✅ Setup Firebase (optional)
4. ✅ Add real driver data via admin panel
5. ✅ Customize theme/colors
6. ✅ Build release APK

---

## Production Checklist

- [ ] Change admin credentials
- [ ] Setup Firebase Authentication
- [ ] Configure Firestore security rules
- [ ] Add app icon
- [ ] Add splash screen image
- [ ] Test on multiple devices
- [ ] Enable ProGuard (Android)
- [ ] Build release version

---

## Support

Check the README.md file for detailed documentation.

---

**Happy Coding! 🚗🏡**
