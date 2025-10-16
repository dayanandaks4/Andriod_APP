import 'package:hive/hive.dart';

part 'stage_model.g.dart';

@HiveType(typeId: 1)
class StageModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String? nameKannada;
  
  @HiveField(3)
  final String? description;
  
  @HiveField(4)
  final int driverCount;
  
  @HiveField(5)
  final DateTime createdAt;

  StageModel({
    required this.id,
    required this.name,
    this.nameKannada,
    this.description,
    this.driverCount = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // From Firestore
  factory StageModel.fromFirestore(Map<String, dynamic> data, String id) {
    return StageModel(
      id: id,
      name: data['name'] ?? '',
      nameKannada: data['nameKannada'],
      description: data['description'],
      driverCount: data['driverCount'] ?? 0,
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'nameKannada': nameKannada,
      'description': description,
      'driverCount': driverCount,
      'createdAt': createdAt,
    };
  }

  // CopyWith method
  StageModel copyWith({
    String? id,
    String? name,
    String? nameKannada,
    String? description,
    int? driverCount,
    DateTime? createdAt,
  }) {
    return StageModel(
      id: id ?? this.id,
      name: name ?? this.name,
      nameKannada: nameKannada ?? this.nameKannada,
      description: description ?? this.description,
      driverCount: driverCount ?? this.driverCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
