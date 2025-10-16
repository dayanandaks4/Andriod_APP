import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'providers/theme_provider.dart';
import 'providers/localization_provider.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/admin_viewmodel.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'views/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase (you'll need to add firebase_options.dart)
  // Uncomment the following line after setting up Firebase
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  // Initialize local storage (Hive)
  // Uncomment after generating adapters with build_runner
  // await LocalStorageService.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Theme Provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        
        // Localization Provider
        ChangeNotifierProvider(create: (_) => LocalizationProvider()),
        
        // ViewModels
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => AdminViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
      ],
      child: Consumer2<ThemeProvider, LocalizationProvider>(
        builder: (context, themeProvider, localizationProvider, child) {
          return MaterialApp(
            title: 'Village Auto Finder',
            debugShowCheckedModeBanner: false,
            
            // Theme
            theme: ThemeProvider.lightTheme,
            darkTheme: ThemeProvider.darkTheme,
            themeMode: themeProvider.themeMode,
            
            // Localization
            locale: localizationProvider.locale,
            supportedLocales: LocalizationProvider.supportedLocales,
            
            // Home
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
