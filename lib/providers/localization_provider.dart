import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationProvider extends ChangeNotifier {
  static const String _languageKey = 'language_code';
  Locale _locale = const Locale('en');
  Map<String, String> _localizedStrings = {};

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;
  bool get isKannada => _locale.languageCode == 'kn';

  LocalizationProvider() {
    _loadLanguage();
  }

  // Load language from SharedPreferences
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'en';
    _locale = Locale(languageCode);
    await _loadLocalizedStrings();
    notifyListeners();
  }

  // Load localized strings from JSON
  Future<void> _loadLocalizedStrings() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/localization/${_locale.languageCode}.json',
      );
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      _localizedStrings = jsonMap.map((key, value) => MapEntry(key, value.toString()));
    } catch (e) {
      // If loading fails, fallback to English
      if (_locale.languageCode != 'en') {
        _locale = const Locale('en');
        await _loadLocalizedStrings();
      }
    }
  }

  // Get translated string
  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  // Operator overload for easier access
  String operator [](String key) => translate(key);

  // Toggle language between English and Kannada
  Future<void> toggleLanguage() async {
    final newLanguage = _locale.languageCode == 'en' ? 'kn' : 'en';
    await setLanguage(newLanguage);
  }

  // Set language explicitly
  Future<void> setLanguage(String languageCode) async {
    if (languageCode != _locale.languageCode) {
      _locale = Locale(languageCode);
      await _loadLocalizedStrings();
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
      
      notifyListeners();
    }
  }

  // Get all supported locales
  static List<Locale> get supportedLocales => [
        const Locale('en'),
        const Locale('kn'),
      ];
}

// Extension for easy access in widgets
extension LocalizationExtension on BuildContext {
  String tr(String key) {
    // This would typically use a Provider.of or context.read
    // For simplicity, returning the key
    return key;
  }
}
