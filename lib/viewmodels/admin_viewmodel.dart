import 'package:flutter/material.dart';
import '../models/driver_model.dart';
import '../models/stage_model.dart';
import '../services/mock_firebase_service.dart';
import '../services/local_storage_service.dart';

class AdminViewModel extends ChangeNotifier {
  final MockFirebaseService _firebaseService = MockFirebaseService();
  final LocalStorageService _localStorageService = LocalStorageService();

  List<DriverModel> _drivers = [];
  List<StageModel> _stages = [];
  bool _isLoading = false;
  String _errorMessage = '';
  String _successMessage = '';

  // Getters
  List<DriverModel> get drivers => _drivers;
  List<StageModel> get stages => _stages;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get successMessage => _successMessage;

  // Get emergency drivers
  List<DriverModel> get emergencyDrivers =>
      _drivers.where((driver) => driver.emergencyAvailable).toList();

  // Initialize
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      await loadDrivers();
      await loadStages();
    } catch (e) {
      _errorMessage = 'Failed to initialize: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load drivers
  Future<void> loadDrivers() async {
    try {
      _firebaseService.getDriversStream().listen((drivers) {
        _drivers = drivers;
        notifyListeners();
      });
    } catch (e) {
      _errorMessage = 'Failed to load drivers: $e';
      notifyListeners();
    }
  }

  // Load stages
  Future<void> loadStages() async {
    try {
      _firebaseService.getStagesStream().listen((stages) {
        _stages = stages;
        notifyListeners();
      });
    } catch (e) {
      _errorMessage = 'Failed to load stages: $e';
      notifyListeners();
    }
  }

  // ==================== DRIVER OPERATIONS ====================

  // Add driver
  Future<bool> addDriver(DriverModel driver) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.addDriver(driver);
      await _firebaseService.updateStageDriverCount(driver.stage);
      _successMessage = 'Driver added successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add driver: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update driver
  Future<bool> updateDriver(DriverModel driver) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.updateDriver(driver);
      await _firebaseService.updateStageDriverCount(driver.stage);
      _successMessage = 'Driver updated successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update driver: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete driver
  Future<bool> deleteDriver(String driverId, String stage) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.deleteDriver(driverId);
      await _firebaseService.updateStageDriverCount(stage);
      _successMessage = 'Driver deleted successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete driver: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Toggle emergency availability
  Future<void> toggleEmergencyAvailability(String driverId, bool available) async {
    try {
      await _firebaseService.toggleEmergencyAvailability(driverId, available);
      _successMessage = 'Emergency availability updated';
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to update emergency availability: $e';
      notifyListeners();
    }
  }

  // ==================== STAGE OPERATIONS ====================

  // Add stage
  Future<bool> addStage(StageModel stage) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.addStage(stage);
      _successMessage = 'Stage added successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add stage: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update stage
  Future<bool> updateStage(StageModel stage) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.updateStage(stage);
      _successMessage = 'Stage updated successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update stage: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete stage
  Future<bool> deleteStage(String stageId) async {
    _isLoading = true;
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();

    try {
      await _firebaseService.deleteStage(stageId);
      _successMessage = 'Stage deleted successfully';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete stage: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Clear messages
  void clearMessages() {
    _errorMessage = '';
    _successMessage = '';
    notifyListeners();
  }
}
