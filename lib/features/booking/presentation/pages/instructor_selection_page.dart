// features/booking/presentation/pages/instructor_selection_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:instrabook/features/booking/domain/models/booking.dart';
import 'package:instrabook/features/booking/domain/models/instructor.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';
import 'package:instrabook/shared/widgets/responsive_layout.dart';
import '../../../../app/providers.dart';

import '../widgets/instructor_card.dart';

class InstructorSelectionPage extends ConsumerStatefulWidget {
  final DateTime selectedDateTime;
  final Service service;
  final Duration duration;

  const InstructorSelectionPage({
    super.key,
    required this.selectedDateTime,
    required this.service,
    required this.duration,
  });

  @override
  ConsumerState<InstructorSelectionPage> createState() => _InstructorSelectionPageState();
}

class _InstructorSelectionPageState extends ConsumerState<InstructorSelectionPage> {
  Instructor? _selectedInstructor;

  @override
  Widget build(BuildContext context) {
    // Используем тестовый провайдер вместо availableInstructorsProvider
    final instructorsAsync = ref.watch(testInstructorsProvider(widget.service.type));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Выбор инструктора'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ResponsiveLayout(
        child: Column(
          children: [
            // Информация о бронировании
            _BookingInfo(
              service: widget.service,
              selectedDateTime: widget.selectedDateTime,
              duration: widget.duration,
            ),
            const SizedBox(height: 24),
            // Заголовок списка инструкторов
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Доступные инструкторы',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(width: 8),
                  instructorsAsync.when(
                    loading: () => const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    error: (error, stack) => const Icon(Icons.error, color: Colors.red),
                    data: (instructors) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        instructors.length.toString(),
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Список инструкторов
            Expanded(
              child: instructorsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) {
                  // Даже при ошибке показываем тестовых инструкторов
                  final fallbackInstructors = _getFallbackInstructors();
                  return _buildInstructorsList(fallbackInstructors);
                },
                data: (instructors) => _buildInstructorsList(instructors),
              ),
            ),
            // Кнопка продолжения
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedInstructor != null ? () {
                    final args = {
                      'booking': _createBooking(_selectedInstructor!),
                      'instructor': _selectedInstructor!,
                    };
                    context.pushNamed('payment', extra: args);
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedInstructor != null
                        ? Theme.of(context).primaryColor
                        : Colors.grey.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _selectedInstructor != null
                        ? 'Перейти к оплате'
                        : 'Выберите инструктора',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructorsList(List<Instructor> instructors) {
    if (instructors.isEmpty) {
      // Если список пустой, показываем тестовых инструкторов
      final fallbackInstructors = _getFallbackInstructors();
      return _buildInstructorsList(fallbackInstructors);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: instructors.length,
      itemBuilder: (context, index) {
        final instructor = instructors[index];
        final isSelected = _selectedInstructor?.id == instructor.id;

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InstructorCard(
            instructor: instructor,
            isSelected: isSelected,
            onTap: () => setState(() {
              _selectedInstructor = isSelected ? null : instructor;
            }),
          ),
        );
      },
    );
  }

  List<Instructor> _getFallbackInstructors() {
    return [
      Instructor(
        id: '1',
        name: 'Алексей Петров (Тест)',
        photoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
        description: 'Опытный инструктор по лыжам с 10-летним стажем.',
        type: InstructorType.ski,
        rating: 4.8,
        experienceYears: 10,
        specialties: ['beginner', 'carving'],
      ),
      Instructor(
        id: '2',
        name: 'Мария Иванова (Тест)',
        photoUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
        description: 'Сертифицированный инструктор по сноуборду.',
        type: InstructorType.snowboard,
        rating: 4.9,
        experienceYears: 7,
        specialties: ['beginner', 'freestyle'],
      ),
      Instructor(
        id: '3',
        name: 'Дмитрий Сидоров (Тест)',
        photoUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
        description: 'Универсальный инструктор с 12-летним опытом.',
        type: InstructorType.universal,
        rating: 4.7,
        experienceYears: 12,
        specialties: ['beginner', 'carving', 'freestyle'],
      ),
    ].where((instructor) => instructor.canTeach(widget.service.type)).toList();
  }

  Booking _createBooking(Instructor instructor) {
    return Booking(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      instructorId: instructor.id,
      serviceId: widget.service.id,
      startTime: widget.selectedDateTime,
      endTime: widget.selectedDateTime.add(widget.duration),
      amount: widget.service.getPriceForDuration(widget.duration),
      status: 'pending',
      createdAt: DateTime.now(),
    );
  }
}

class _BookingInfo extends StatelessWidget {
  final Service service;
  final DateTime selectedDateTime;
  final Duration duration;

  const _BookingInfo({
    required this.service,
    required this.selectedDateTime,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final totalPrice = service.getPriceForDuration(duration);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(
            service.type == ServiceType.ski ? Icons.downhill_skiing : Icons.snowboarding,
            color: Theme.of(context).primaryColor,
            size: 40,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatDate(selectedDateTime)} • ${_formatTime(selectedDateTime)} - ${_formatTime(selectedDateTime.add(duration))}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_formatDuration(duration)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${totalPrice.toInt()} руб.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;

    if (hours == 0) {
      return '$minutes мин';
    } else if (minutes == 0) {
      if (hours == 1) return '1 час';
      if (hours == 2) return '2 часа';
      if (hours == 3) return '3 часа';
      if (hours == 4) return '4 часа';
      return '$hours часов';
    } else {
      return '$hours ч $minutes мин';
    }
  }
}