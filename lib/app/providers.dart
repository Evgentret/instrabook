// app/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/booking/domain/repositories/booking_repository.dart';
import '../features/booking/domain/repositories/instructor_repository.dart';
import '../core/services/appwrite_service.dart';
import '../features/booking/domain/models/service.dart';
import '../features/booking/domain/models/instructor.dart';

// Appwrite Service
final appwriteServiceProvider = Provider<AppwriteService>((ref) {
  return AppwriteService();
});

// Конкретные реализации репозиториев
final instructorRepositoryProvider = Provider<InstructorRepository>((ref) {
  final appwriteService = ref.read(appwriteServiceProvider);
  return InstructorRepositoryImpl(appwriteService);
});

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  final appwriteService = ref.read(appwriteServiceProvider);
  return BookingRepositoryImpl(appwriteService);
});

// Modern State Providers с Notifier (Riverpod 3.0+)
class SelectedDateTimeNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    return DateTime.now();
  }

  void setDateTime(DateTime dateTime) {
    state = dateTime;
  }
}

final selectedDateTimeProvider = NotifierProvider<SelectedDateTimeNotifier, DateTime>(
  SelectedDateTimeNotifier.new,
);

class SelectedServiceTypeNotifier extends Notifier<ServiceType> {
  @override
  ServiceType build() {
    return ServiceType.ski;
  }

  void setServiceType(ServiceType serviceType) {
    state = serviceType;
  }
}

final selectedServiceTypeProvider = NotifierProvider<SelectedServiceTypeNotifier, ServiceType>(
  SelectedServiceTypeNotifier.new,
);

class SelectedServiceNotifier extends Notifier<Service?> {
  @override
  Service? build() {
    return null;
  }

  void setService(Service? service) {
    state = service;
  }

  void clear() {
    state = null;
  }
}

final selectedServiceProvider = NotifierProvider<SelectedServiceNotifier, Service?>(
  SelectedServiceNotifier.new,
);

class SelectedInstructorNotifier extends Notifier<Instructor?> {
  @override
  Instructor? build() {
    return null;
  }

  void setInstructor(Instructor? instructor) {
    state = instructor;
  }

  void clear() {
    state = null;
  }
}

final selectedInstructorProvider = NotifierProvider<SelectedInstructorNotifier, Instructor?>(
  SelectedInstructorNotifier.new,
);

final availableInstructorsProvider = FutureProvider
    .family<List<Instructor>, Map<String, dynamic>>((ref, params) async {
  final repository = ref.read(instructorRepositoryProvider);
  try {
    return await repository.getAvailableInstructors(
      startTime: params['startTime'] as DateTime,
      endTime: params['endTime'] as DateTime,
      serviceType: params['serviceType'] as ServiceType,
    );
  } catch (e) {
    // В случае ошибки возвращаем тестовых инструкторов
    return _getFallbackInstructors(params['serviceType'] as ServiceType);
  }
});
List<Instructor> _getFallbackInstructors(ServiceType serviceType) {
  final instructors = [
    Instructor(
      id: '1',
      name: 'Алексей Петров',
      photoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
      description: 'Опытный инструктор по лыжам с 10-летним стажем. Специализируюсь на обучении начинающих и технике карвинга.',
      type: InstructorType.ski,
      rating: 4.8,
      experienceYears: 10,
      specialties: ['beginner', 'carving', 'children'],
    ),
    Instructor(
      id: '2',
      name: 'Мария Иванова',
      photoUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
      description: 'Сертифицированный инструктор по сноуборду. Обучу основам катания и помогу освоить фристайл.',
      type: InstructorType.snowboard,
      rating: 4.9,
      experienceYears: 7,
      specialties: ['beginner', 'freestyle', 'adults'],
    ),
    Instructor(
      id: '3',
      name: 'Дмитрий Сидоров',
      photoUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
      description: 'Универсальный инструктор с 12-летним опытом. Обучаю как лыжам, так и сноуборду для любого уровня.',
      type: InstructorType.universal,
      rating: 4.7,
      experienceYears: 12,
      specialties: ['beginner', 'carving', 'freestyle', 'advanced'],
    ),
  ];

  return instructors.where((instructor) => instructor.canTeach(serviceType)).toList();
}
final testInstructorsProvider = FutureProvider
    .family<List<Instructor>, ServiceType>((ref, serviceType) async {
  await Future.delayed(const Duration(milliseconds: 500)); // Симуляция загрузки
  return _getFallbackInstructors(serviceType);
});
// Services Provider - расширим список услуг для тестирования
final servicesProvider = FutureProvider.autoDispose
    .family<List<Service>, ServiceType>((ref, serviceType) async {
  return _getMockServices(serviceType);
});

List<Service> _getMockServices(ServiceType type) {
  if (type == ServiceType.ski) {
    return [
      Service(
        id: '1',
        name: 'Лыжи для начинающих',
        description: 'Обучение основам катания на лыжах для новичков',
        type: ServiceType.ski,
        style: 'beginner',
        pricing: {
          Duration(hours: 1): 1000.0,
          Duration(hours: 2): 1900.0,
          Duration(hours: 3): 2500.0,
          Duration(hours: 4): 3200.0,
        },
        minDuration: 60,
        maxDuration: 240,
      ),
      Service(
        id: '2',
        name: 'Карвинг на лыжах',
        description: 'Обучение технике карвинга для продвинутых',
        type: ServiceType.ski,
        style: 'carving',
        pricing: {
          Duration(hours: 1): 1500.0,
          Duration(hours: 2): 2800.0,
          Duration(hours: 3): 3800.0,
        },
        minDuration: 60,
        maxDuration: 180,
      ),
      Service(
        id: '3',
        name: 'Детское обучение лыжам',
        description: 'Специальная программа для детей от 5 лет',
        type: ServiceType.ski,
        style: 'children',
        pricing: {
          Duration(hours: 1): 800.0,
          Duration(hours: 2): 1500.0,
        },
        minDuration: 60,
        maxDuration: 120,
      ),
    ];
  } else {
    return [
      Service(
        id: '4',
        name: 'Сноуборд для начинающих',
        description: 'Обучение основам катания на сноуборде',
        type: ServiceType.snowboard,
        style: 'beginner',
        pricing: {
          Duration(hours: 1): 1100.0,
          Duration(hours: 2): 2000.0,
          Duration(hours: 3): 2700.0,
        },
        minDuration: 60,
        maxDuration: 180,
      ),
      Service(
        id: '5',
        name: 'Фристайл на сноуборде',
        description: 'Обучение трюкам и фристайлу в сноупарке',
        type: ServiceType.snowboard,
        style: 'freestyle',
        pricing: {
          Duration(hours: 1): 1300.0,
          Duration(hours: 2): 2400.0,
          Duration(hours: 3): 3300.0,
        },
        minDuration: 60,
        maxDuration: 180,
      ),
      Service(
        id: '6',
        name: 'Продвинутый сноуборд',
        description: 'Техники для опытных райдеров',
        type: ServiceType.snowboard,
        style: 'advanced',
        pricing: {
          Duration(hours: 1): 1400.0,
          Duration(hours: 2): 2600.0,
        },
        minDuration: 60,
        maxDuration: 120,
      ),
    ];
  }
}

class SelectedDurationNotifier extends Notifier<Duration?> {
  @override
  Duration? build() {
    return null;
  }

  void setDuration(Duration? duration) {
    state = duration;
  }

  void clear() {
    state = null;
  }
}

final selectedDurationProvider = NotifierProvider<SelectedDurationNotifier, Duration?>(
  SelectedDurationNotifier.new,
);