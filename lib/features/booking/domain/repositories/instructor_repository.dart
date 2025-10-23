// features/booking/domain/repositories/instructor_repository.dart
import 'package:instrabook/core/services/appwrite_service.dart';

import '../models/instructor.dart';
import '../models/service.dart';

abstract class InstructorRepository {
  Future<List<Instructor>> getAvailableInstructors({
    required DateTime startTime,
    required DateTime endTime,
    required ServiceType serviceType,
  });

  Future<List<Instructor>> getAllInstructors();
  Future<Instructor> getInstructorById(String id);
}

class InstructorRepositoryImpl implements InstructorRepository {
  final AppwriteService _appwriteService;

  InstructorRepositoryImpl(this._appwriteService);

  @override
  Future<List<Instructor>> getAvailableInstructors({
    required DateTime startTime,
    required DateTime endTime,
    required ServiceType serviceType,
  }) async {
    // Всегда возвращаем тестовых инструкторов
    await Future.delayed(const Duration(milliseconds: 500));
    return _getTestInstructors().where((instructor) => instructor.canTeach(serviceType)).toList();
  }

  @override
  Future<List<Instructor>> getAllInstructors() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _getTestInstructors();
  }

  @override
  Future<Instructor> getInstructorById(String id) async {
    final instructors = await getAllInstructors();
    return instructors.firstWhere((instructor) => instructor.id == id);
  }

  List<Instructor> _getTestInstructors() {
    return [
      Instructor(
        id: '1',
        name: 'Алексей Петров',
        photoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
        description: 'Опытный инструктор по лыжам с 10-летним стажем.',
        type: InstructorType.ski,
        rating: 4.8,
        experienceYears: 10,
        specialties: ['beginner', 'carving'],
      ),
      Instructor(
        id: '2',
        name: 'Мария Иванова',
        photoUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
        description: 'Сертифицированный инструктор по сноуборду.',
        type: InstructorType.snowboard,
        rating: 4.9,
        experienceYears: 7,
        specialties: ['beginner', 'freestyle'],
      ),
      Instructor(
        id: '3',
        name: 'Дмитрий Сидоров',
        photoUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
        description: 'Универсальный инструктор с 12-летним опытом.',
        type: InstructorType.universal,
        rating: 4.7,
        experienceYears: 12,
        specialties: ['beginner', 'carving', 'freestyle'],
      ),
    ];
  }
}