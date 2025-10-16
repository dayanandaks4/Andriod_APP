import 'package:hive_flutter/hive_flutter.dart';
import '../models/driver_model.dart';
import '../models/stage_model.dart';

class LocalStorageService {
  static const String driversBox = 'drivers';
  static const String stagesBox = 'stages';

  // Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters (these need to be generated with build_runner)
    // Hive.registerAdapter(DriverModelAdapter());
    // Hive.registerAdapter(StageModelAdapter());
    
    await Hive.openBox<DriverModel>(driversBox);
    await Hive.openBox<StageModel>(stagesBox);
  }

  // ==================== DRIVERS ====================

  // Get drivers box
  Box<DriverModel> get _driversBox => Hive.box<DriverModel>(driversBox);

  // Save drivers to local cache
  Future<void> saveDrivers(List<DriverModel> drivers) async {
    await _driversBox.clear();
    for (var driver in drivers) {
      await _driversBox.put(driver.id, driver);
    }
  }

  // Get all cached drivers
  List<DriverModel> getCachedDrivers() {
    return _driversBox.values.toList();
  }

  // Get drivers by stage
  List<DriverModel> getCachedDriversByStage(String stage) {
    return _driversBox.values.where((driver) => driver.stage == stage).toList();
  }

  // Get emergency drivers
  List<DriverModel> getCachedEmergencyDrivers() {
    return _driversBox.values
        .where((driver) => driver.emergencyAvailable)
        .toList();
  }

  // Save single driver
  Future<void> saveDriver(DriverModel driver) async {
    await _driversBox.put(driver.id, driver);
  }

  // Delete driver
  Future<void> deleteDriver(String driverId) async {
    await _driversBox.delete(driverId);
  }

  // ==================== STAGES ====================

  // Get stages box
  Box<StageModel> get _stagesBox => Hive.box<StageModel>(stagesBox);

  // Save stages to local cache
  Future<void> saveStages(List<StageModel> stages) async {
    await _stagesBox.clear();
    for (var stage in stages) {
      await _stagesBox.put(stage.id, stage);
    }
  }

  // Get all cached stages
  List<StageModel> getCachedStages() {
    return _stagesBox.values.toList();
  }

  // Save single stage
  Future<void> saveStage(StageModel stage) async {
    await _stagesBox.put(stage.id, stage);
  }

  // Delete stage
  Future<void> deleteStage(String stageId) async {
    await _stagesBox.delete(stageId);
  }

  // Clear all cache
  Future<void> clearCache() async {
    await _driversBox.clear();
    await _stagesBox.clear();
  }
}
