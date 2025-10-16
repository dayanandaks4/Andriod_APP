import 'package:hive/hive.dart';

part 'driver_model.g.dart';

@HiveType(typeId: 0)
class DriverModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String phone;
  
  @HiveField(3)
  final String? whatsappNumber;
  
  @HiveField(4)
  final String stage;
  
  @HiveField(5)
  final bool emergencyAvailable;
  
  @HiveField(6)
  final DateTime createdAt;
  
  @HiveField(7)
  final DateTime updatedAt;

  DriverModel({
    required this.id,
    required this.name,
    required this.phone,
    this.whatsappNumber,
    required this.stage,
    this.emergencyAvailable = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  // From Firestore
  factory DriverModel.fromFirestore(Map<String, dynamic> data, String id) {
    return DriverModel(
      id: id,
      name: data['name'] ?? '',
      phone: data['phone'] ?? '',
      whatsappNumber: data['whatsappNumber'],
      stage: data['stage'] ?? '',
      emergencyAvailable: data['emergencyAvailable'] ?? false,
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
      updatedAt: data['updatedAt']?.toDate() ?? DateTime.now(),
    );
  }

  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'phone': phone,
      'whatsappNumber': whatsappNumber,
      'stage': stage,
      'emergencyAvailable': emergencyAvailable,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  // CopyWith method
  DriverModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? whatsappNumber,
    String? stage,
    bool? emergencyAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DriverModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      stage: stage ?? this.stage,
      emergencyAvailable: emergencyAvailable ?? this.emergencyAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
