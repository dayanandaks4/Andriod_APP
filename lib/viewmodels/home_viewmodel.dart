import 'package:flutter/material.dart';
import '../models/driver_model.dart';
import '../models/stage_model.dart';
import '../services/mock_firebase_service.dart';
import '../services/local_storage_service.dart';

class HomeViewModel extends ChangeNotifier {
  final MockFirebaseService _firebaseService = MockFirebaseService();
  final LocalStorageService _localStorageService = LocalStorageService();

  List<DriverModel> _drivers = [];
  List<StageModel> _stages = [];
  List<DriverModel> _filteredDrivers = [];
  bool _isLoading = false;
  bool _isOffline = false;
  String _errorMessage = '';
  String _searchQuery = '';
  String? _selectedStage;

  // Getters
  List<DriverModel> get drivers => _filteredDrivers;
  List<StageModel> get stages => _stages;
  bool get isLoading => _isLoading;
  bool get isOffline => _isOffline;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String? get selectedStage => _selectedStage;

  // Get drivers grouped by stage
  Map<String, List<DriverModel>> get driversByStage {
    final Map<String, List<DriverModel>> grouped = {};
    for (var driver in _filteredDrivers) {
      if (!grouped.containsKey(driver.stage)) {
        grouped[driver.stage] = [];
      }
      grouped[driver.stage]!.add(driver);
    }
    return grouped;
  }

  // Initialize and load data
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load dummy data for demo purposes
      _loadDummyData();
      
      // Then load from Firebase
      await loadDrivers();
      await loadStages();
      
      _isOffline = false;
    } catch (e) {
      _isOffline = true;
      _errorMessage = 'Failed to load data: $e';
      
      // Fallback to dummy data if offline and no cache
      if (_drivers.isEmpty) {
        _loadDummyData();
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load drivers from Firebase
  Future<void> loadDrivers() async {
    try {
      _firebaseService.getDriversStream().listen((drivers) {
        if (drivers.isNotEmpty) {
          _drivers = drivers;
          _applyFilters();
        }
      });
    } catch (e) {
      _errorMessage = 'Failed to load drivers: $e';
      _isOffline = true;
      notifyListeners();
    }
  }

  // Load stages from Firebase
  Future<void> loadStages() async {
    try {
      _firebaseService.getStagesStream().listen((stages) {
        if (stages.isNotEmpty) {
          _stages = stages;
          notifyListeners();
        }
      });
    } catch (e) {
      _errorMessage = 'Failed to load stages: $e';
      notifyListeners();
    }
  }

  // Search drivers
  void searchDrivers(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
  }

  // Filter by stage
  void filterByStage(String? stage) {
    _selectedStage = stage;
    _applyFilters();
  }

  // Apply all filters
  void _applyFilters() {
    _filteredDrivers = _drivers.where((driver) {
      final matchesSearch = _searchQuery.isEmpty ||
          driver.name.toLowerCase().contains(_searchQuery) ||
          driver.stage.toLowerCase().contains(_searchQuery);
      
      final matchesStage = _selectedStage == null ||
          _selectedStage == 'All' ||
          driver.stage == _selectedStage;
      
      return matchesSearch && matchesStage;
    }).toList();
    
    notifyListeners();
  }

  // Refresh data
  Future<void> refresh() async {
    await initialize();
  }

  // Load dummy data for offline mode
  void _loadDummyData() {
    _stages = [
      StageModel(id: '1', name: 'Main Market', nameKannada: 'ಮುಖ್ಯ ಮಾರುಕಟ್ಟೆ', driverCount: 3),
      StageModel(id: '2', name: 'Bus Stand', nameKannada: 'ಬಸ್ ನಿಲ್ದಾಣ', driverCount: 2),
      StageModel(id: '3', name: 'Temple Road', nameKannada: 'ದೇವಸ್ಥಾನ ರಸ್ತೆ', driverCount: 2),
      StageModel(id: '4', name: 'School Area', nameKannada: 'ಶಾಲಾ ಪ್ರದೇಶ', driverCount: 1),
    ];

    _drivers = [
      DriverModel(
        id: '1',
        name: 'Raju Kumar',
        phone: '+91 9876543210',
        whatsappNumber: '+91 9876543210',
        stage: 'Main Market',
        emergencyAvailable: true,
      ),
      DriverModel(
        id: '2',
        name: 'Manjunath',
        phone: '+91 9876543211',
        whatsappNumber: '+91 9876543211',
        stage: 'Main Market',
        emergencyAvailable: false,
      ),
      DriverModel(
        id: '3',
        name: 'Suresh Patil',
        phone: '+91 9876543212',
        stage: 'Bus Stand',
        emergencyAvailable: true,
      ),
      DriverModel(
        id: '4',
        name: 'Krishna',
        phone: '+91 9876543213',
        whatsappNumber: '+91 9876543213',
        stage: 'Bus Stand',
        emergencyAvailable: false,
      ),
      DriverModel(
        id: '5',
        name: 'Ganesh Naik',
        phone: '+91 9876543214',
        stage: 'Temple Road',
        emergencyAvailable: true,
      ),
      DriverModel(
        id: '6',
        name: 'Ramesh',
        phone: '+91 9876543215',
        whatsappNumber: '+91 9876543215',
        stage: 'Temple Road',
        emergencyAvailable: false,
      ),
      DriverModel(
        id: '7',
        name: 'Prakash Gowda',
        phone: '+91 9876543216',
        stage: 'Main Market',
        emergencyAvailable: false,
      ),
      DriverModel(
        id: '8',
        name: 'Vijay Kumar',
        phone: '+91 9876543217',
        whatsappNumber: '+91 9876543217',
        stage: 'School Area',
        emergencyAvailable: true,
      ),
    ];

    _filteredDrivers = _drivers;
    notifyListeners();
  }
}
