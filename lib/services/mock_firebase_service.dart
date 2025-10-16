import '../models/driver_model.dart';
import '../models/stage_model.dart';

class MockFirebaseService {
  // Mock data storage
  final List<DriverModel> _drivers = [];
  final List<StageModel> _stages = [
    StageModel(
      id: '1',
      name: 'Village Center',
      description: 'Main village square',
      driverCount: 0,
    ),
    StageModel(
      id: '2',
      name: 'Bus Stand',
      description: 'Near the bus stand',
      driverCount: 0,
    ),
    StageModel(
      id: '3',
      name: 'Market Area',
      description: 'Near market complex',
      driverCount: 0,
    ),
  ];

  // ==================== DRIVERS ====================

  // Get all drivers
  Stream<List<DriverModel>> getDriversStream() {
    return Stream.value(_drivers);
  }

  // Get drivers by stage
  Stream<List<DriverModel>> getDriversByStage(String stage) {
    final filtered = _drivers.where((d) => d.stage == stage).toList();
    return Stream.value(filtered);
  }

  // Get emergency drivers
  Stream<List<DriverModel>> getEmergencyDrivers() {
    final filtered = _drivers.where((d) => d.emergencyAvailable).toList();
    return Stream.value(filtered);
  }

  // Add driver
  Future<String> addDriver(DriverModel driver) async {
    final newDriver = DriverModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: driver.name,
      phone: driver.phone,
      whatsappNumber: driver.whatsappNumber,
      stage: driver.stage,
      emergencyAvailable: driver.emergencyAvailable,
      createdAt: driver.createdAt,
      updatedAt: driver.updatedAt,
    );
    _drivers.add(newDriver);
    await _updateStageDriverCount(driver.stage);
    return newDriver.id;
  }

  // Update driver
  Future<void> updateDriver(DriverModel driver) async {
    final index = _drivers.indexWhere((d) => d.id == driver.id);
    if (index != -1) {
      _drivers[index] = driver;
      await _updateStageDriverCount(driver.stage);
    }
  }

  // Delete driver
  Future<void> deleteDriver(String driverId) async {
    final driver = _drivers.firstWhere((d) => d.id == driverId);
    _drivers.removeWhere((d) => d.id == driverId);
    await _updateStageDriverCount(driver.stage);
  }

  // Toggle emergency availability
  Future<void> toggleEmergencyAvailability(String driverId, bool available) async {
    final index = _drivers.indexWhere((d) => d.id == driverId);
    if (index != -1) {
      _drivers[index] = DriverModel(
        id: _drivers[index].id,
        name: _drivers[index].name,
        phone: _drivers[index].phone,
        whatsappNumber: _drivers[index].whatsappNumber,
        stage: _drivers[index].stage,
        emergencyAvailable: available,
        createdAt: _drivers[index].createdAt,
        updatedAt: DateTime.now(),
      );
    }
  }

  // ==================== STAGES ====================

  // Get all stages
  Stream<List<StageModel>> getStagesStream() {
    return Stream.value(_stages);
  }

  // Get all stages (one-time)
  Future<List<StageModel>> getStages() async {
    return _stages;
  }

  // Add stage
  Future<String> addStage(StageModel stage) async {
    final newStage = StageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: stage.name,
      description: stage.description,
      driverCount: stage.driverCount,
    );
    _stages.add(newStage);
    return newStage.id;
  }

  // Update stage
  Future<void> updateStage(StageModel stage) async {
    final index = _stages.indexWhere((s) => s.id == stage.id);
    if (index != -1) {
      _stages[index] = stage;
    }
  }

  // Delete stage
  Future<void> deleteStage(String stageId) async {
    _stages.removeWhere((s) => s.id == stageId);
  }

  // Update stage driver count
  Future<void> _updateStageDriverCount(String stageName) async {
    final driverCount = _drivers.where((d) => d.stage == stageName).length;
    final index = _stages.indexWhere((s) => s.name == stageName);
    if (index != -1) {
      _stages[index] = StageModel(
        id: _stages[index].id,
        name: _stages[index].name,
        description: _stages[index].description,
        driverCount: driverCount,
      );
    }
  }

  Future<void> updateStageDriverCount(String stageName) async {
    await _updateStageDriverCount(stageName);
  }
}
