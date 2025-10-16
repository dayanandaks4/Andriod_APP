# 🚗🏡 Village Auto Finder App

A Flutter application designed to help villagers easily find and connect with local auto drivers.

## 📱 Features

### User Features
- **Home Screen**: View all drivers grouped by stage (village area)
- **Search & Filter**: Search drivers by name or filter by stage
- **Emergency Button**: Quick access to drivers available for emergency rides
- **Call & WhatsApp**: Direct call or WhatsApp message to drivers
- **Offline Support**: Cached data available when offline
- **Language Toggle**: Switch between English and Kannada
- **Theme Support**: Light and Dark theme options

### Admin Features
- **Admin Dashboard**: Secure login (username: `admin`, password: `admin123`)
- **Manage Drivers**: Add, edit, delete driver information
- **Manage Stages**: Add, edit, delete village stages/areas
- **Emergency Management**: Mark drivers as emergency-available
- **Real-time Updates**: Sync with Firebase Firestore

## 🏗️ Architecture

- **Framework**: Flutter (Material Design 3)
- **Architecture**: MVVM (Model-View-ViewModel)
- **State Management**: Provider
- **Database**: Firebase Firestore (online) + Hive (offline caching)
- **Localization**: JSON files for English & Kannada

## 📂 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/                            # Data models
│   ├── driver_model.dart             # Driver entity
│   ├── driver_model.g.dart           # Hive adapter (generated)
│   ├── stage_model.dart              # Stage entity
│   └── stage_model.g.dart            # Hive adapter (generated)
├── views/                             # UI Screens
│   ├── splash_screen.dart            # Splash screen
│   ├── home_screen.dart              # Main home screen
│   ├── emergency_screen.dart         # Emergency drivers screen
│   ├── login_screen.dart             # Admin login
│   ├── admin_dashboard.dart          # Admin panel
│   ├── add_driver_screen.dart        # Add/Edit driver
│   └── add_stage_screen.dart         # Add/Edit stage
├── viewmodels/                        # Business logic
│   ├── home_viewmodel.dart           # Home screen logic
│   ├── admin_viewmodel.dart          # Admin operations
│   └── auth_viewmodel.dart           # Authentication
├── providers/                         # State providers
│   ├── theme_provider.dart           # Theme management
│   └── localization_provider.dart    # Language management
├── services/                          # Backend services
│   ├── firebase_service.dart         # Firestore operations
│   └── local_storage_service.dart    # Hive caching
└── widgets/                           # Reusable widgets
    └── driver_card_widget.dart       # Driver card UI

assets/
└── localization/
    ├── en.json                        # English translations
    └── kn.json                        # Kannada translations
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Firebase project (for Firestore)
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   cd b:\Andriod_APP
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters** (Optional, already generated)
   ```bash
   flutter pub run build_runner build
   ```

4. **Setup Firebase** (Required for full functionality)
   - Create a Firebase project at https://console.firebase.google.com
   - Add an Android/iOS app to your Firebase project
   - Download `google-services.json` (Android) or `GoogleService-Info.plist` (iOS)
   - Place the files in the appropriate directories
   - Run: `flutterfire configure`

5. **Run the app**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### Firebase Setup

To enable Firebase:

1. Install Firebase CLI and FlutterFire CLI:
   ```bash
   npm install -g firebase-tools
   dart pub global activate flutterfire_cli
   ```

2. Configure Firebase:
   ```bash
   flutterfire configure
   ```

3. Uncomment the Firebase initialization in `lib/main.dart`:
   ```dart
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   ```

### Firestore Collections

The app uses two collections:
- `drivers`: Stores driver information
- `stages`: Stores village stage information

### Local Storage

The app uses Hive for offline caching. To enable:

1. Uncomment in `lib/main.dart`:
   ```dart
   await LocalStorageService.init();
   ```

2. Uncomment in `lib/services/local_storage_service.dart`:
   ```dart
   Hive.registerAdapter(DriverModelAdapter());
   Hive.registerAdapter(StageModelAdapter());
   ```

## 📱 Screens

### 1. Splash Screen
- Animated app logo and loading indicator

### 2. Home Screen
- List of all drivers grouped by stage
- Search bar for filtering
- Stage filter chips
- Language and theme toggle
- Floating emergency button

### 3. Emergency Screen
- Shows only emergency-available drivers
- Grouped by stage with count badges

### 4. Admin Login
- Username: `admin`
- Password: `admin123`

### 5. Admin Dashboard
- **Manage Drivers Tab**: Add, edit, delete drivers
- **Manage Stages Tab**: Add, edit, delete stages
- **Emergency Tab**: View emergency-available drivers

## 🌐 Localization

The app supports:
- **English** (en)
- **Kannada** (kn)

Translation files are located in `assets/localization/`.

## 🎨 Theming

- **Light Theme**: Default material design colors
- **Dark Theme**: Dark mode with adjusted colors
- Material Design 3 components
- Responsive layouts for different screen sizes

## 🔐 Admin Credentials

**Default Admin Login:**
- Username: `admin`
- Password: `admin123`

⚠️ **Important**: Change these credentials in production!

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1                  # State management
  firebase_core: ^2.24.2            # Firebase core
  cloud_firestore: ^4.13.6          # Firestore database
  hive: ^2.2.3                      # Local storage
  hive_flutter: ^1.1.0              # Hive Flutter integration
  shared_preferences: ^2.2.2        # Simple key-value storage
  url_launcher: ^6.2.2              # Launch phone/WhatsApp
  intl: ^0.18.1                     # Internationalization

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1             # Linting rules
  hive_generator: ^2.0.1            # Generate Hive adapters
  build_runner: ^2.4.7              # Code generation
```

## 🧪 Testing

Run tests:
```bash
flutter test
```

## 📱 Building for Production

### Android
```bash
flutter build apk --release
# Or for app bundle
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🐛 Known Issues & Limitations

1. **Firebase not configured**: The app works with dummy data if Firebase is not set up
2. **Hive adapters**: Need to be generated with `build_runner`
3. **Admin authentication**: Currently uses hardcoded credentials (use Firebase Auth in production)

## 🛠️ Future Enhancements

- [ ] Firebase Authentication for admin
- [ ] Driver ratings and reviews
- [ ] Ride booking system
- [ ] Push notifications for emergency requests
- [ ] Driver availability status (online/offline)
- [ ] GPS location tracking
- [ ] Trip history
- [ ] Multiple language support (Hindi, Tamil, etc.)

## 📄 License

This project is created for educational purposes.

## 👨‍💻 Developer Notes

- The app includes dummy data that loads automatically if Firebase is not configured
- All screens are fully functional with placeholder data
- The UI is optimized for low-end devices
- Large fonts and clear icons for better village-friendly experience

## 📞 Support

For issues or questions, please check the code comments and documentation within each file.

---

**Built with ❤️ using Flutter**
