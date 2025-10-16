import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/driver_model.dart';
import '../models/stage_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collections
  static const String driversCollection = 'drivers';
  static const String stagesCollection = 'stages';

  // ==================== DRIVERS ====================

  // Get all drivers
  Stream<List<DriverModel>> getDriversStream() {
    return _firestore
        .collection(driversCollection)
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DriverModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  // Get drivers by stage
  Stream<List<DriverModel>> getDriversByStage(String stage) {
    return _firestore
        .collection(driversCollection)
        .where('stage', isEqualTo: stage)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DriverModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  // Get emergency drivers
  Stream<List<DriverModel>> getEmergencyDrivers() {
    return _firestore
        .collection(driversCollection)
        .where('emergencyAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DriverModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  // Add driver
  Future<String> addDriver(DriverModel driver) async {
    try {
      final docRef = await _firestore
          .collection(driversCollection)
          .add(driver.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add driver: $e');
    }
  }

  // Update driver
  Future<void> updateDriver(DriverModel driver) async {
    try {
      await _firestore
          .collection(driversCollection)
          .doc(driver.id)
          .update(driver.toFirestore());
    } catch (e) {
      throw Exception('Failed to update driver: $e');
    }
  }

  // Delete driver
  Future<void> deleteDriver(String driverId) async {
    try {
      await _firestore.collection(driversCollection).doc(driverId).delete();
    } catch (e) {
      throw Exception('Failed to delete driver: $e');
    }
  }

  // Toggle emergency availability
  Future<void> toggleEmergencyAvailability(String driverId, bool available) async {
    try {
      await _firestore.collection(driversCollection).doc(driverId).update({
        'emergencyAvailable': available,
        'updatedAt': DateTime.now(),
      });
    } catch (e) {
      throw Exception('Failed to toggle emergency availability: $e');
    }
  }

  // ==================== STAGES ====================

  // Get all stages
  Stream<List<StageModel>> getStagesStream() {
    return _firestore
        .collection(stagesCollection)
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StageModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  // Get all stages (one-time)
  Future<List<StageModel>> getStages() async {
    try {
      final snapshot = await _firestore
          .collection(stagesCollection)
          .orderBy('name')
          .get();
      return snapshot.docs
          .map((doc) => StageModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get stages: $e');
    }
  }

  // Add stage
  Future<String> addStage(StageModel stage) async {
    try {
      final docRef = await _firestore
          .collection(stagesCollection)
          .add(stage.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add stage: $e');
    }
  }

  // Update stage
  Future<void> updateStage(StageModel stage) async {
    try {
      await _firestore
          .collection(stagesCollection)
          .doc(stage.id)
          .update(stage.toFirestore());
    } catch (e) {
      throw Exception('Failed to update stage: $e');
    }
  }

  // Delete stage
  Future<void> deleteStage(String stageId) async {
    try {
      await _firestore.collection(stagesCollection).doc(stageId).delete();
    } catch (e) {
      throw Exception('Failed to delete stage: $e');
    }
  }

  // Update stage driver count
  Future<void> updateStageDriverCount(String stageName) async {
    try {
      final drivers = await _firestore
          .collection(driversCollection)
          .where('stage', isEqualTo: stageName)
          .get();
      
      final stages = await _firestore
          .collection(stagesCollection)
          .where('name', isEqualTo: stageName)
          .get();
      
      if (stages.docs.isNotEmpty) {
        await stages.docs.first.reference.update({
          'driverCount': drivers.docs.length,
        });
      }
    } catch (e) {
      throw Exception('Failed to update stage driver count: $e');
    }
  }
}
