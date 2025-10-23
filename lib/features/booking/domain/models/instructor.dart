//instructor.dart
import 'package:instrabook/features/booking/domain/models/service.dart';

enum InstructorType {
  ski,
  snowboard,
  universal,
}

class Instructor {
  final String id;
  final String name;
  final String photoUrl;
  final String description;
  final InstructorType type;
  final double rating;
  final int experienceYears;
  final List<String> specialties;

  Instructor({
    required this.id,
    required this.name,
    required this.photoUrl,
    required this.description,
    required this.type,
    required this.rating,
    required this.experienceYears,
    required this.specialties,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      photoUrl: json['photoUrl'] ?? '',
      description: json['description'] ?? '',
      type: InstructorType.values.firstWhere(
            (e) => e.toString() == 'InstructorType.${json['type']}',
        orElse: () => InstructorType.universal,
      ),
      rating: (json['rating'] ?? 0).toDouble(),
      experienceYears: json['experienceYears'] ?? 0,
      specialties: List<String>.from(json['specialties'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'photoUrl': photoUrl,
      'description': description,
      'type': type.toString().split('.').last,
      'rating': rating,
      'experienceYears': experienceYears,
      'specialties': specialties,
    };
  }

  bool canTeach(ServiceType serviceType) {
    switch (type) {
      case InstructorType.ski:
        return serviceType == ServiceType.ski;
      case InstructorType.snowboard:
        return serviceType == ServiceType.snowboard;
      case InstructorType.universal:
        return true;
    }
  }
}