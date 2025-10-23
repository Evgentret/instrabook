// features/booking/presentation/widgets/time_slot_grid.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/utils/time_utils.dart';

class TimeSlotGrid extends ConsumerWidget {
  const TimeSlotGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDateTime = ref.watch(selectedDateTimeProvider);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DateSelector(selectedDate: selectedDateTime),
          const SizedBox(height: 16),
          Expanded(
            child: _TimeGrid(selectedDate: selectedDateTime),
          ),
        ],
      ),
    );
  }
}

class _DateSelector extends ConsumerWidget {
  final DateTime selectedDate;

  const _DateSelector({required this.selectedDate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dates = List.generate(7, (index) {
      final date = DateTime.now().add(Duration(days: index));
      return date;
    });

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected = isSameDay(selectedDate, date);

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              onTap: () {
                ref.read(selectedDateTimeProvider.notifier).setDateTime(date);
              },
              child: Container(
                width: 70,
                decoration: BoxDecoration(
                  color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ] : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      getWeekdayName(date.weekday),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _getMonthName(date.month),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black54,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getMonthName(int month) {
    const months = ['', 'янв', 'фев', 'мар', 'апр', 'май', 'июн', 'июл', 'авг', 'сен', 'окт', 'ноя', 'дек'];
    return months[month];
  }
}

class _TimeGrid extends ConsumerWidget {
  final DateTime selectedDate;

  const _TimeGrid({required this.selectedDate});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeSlots = generateTimeSlots(selectedDate);
    final selectedDateTime = ref.watch(selectedDateTimeProvider);

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 6,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 2,
      ),
      itemCount: timeSlots.length,
      itemBuilder: (context, index) {
        final slot = timeSlots[index];
        final isSelected = selectedDateTime == slot;
        // Для тестирования всегда доступны слоты в будущем
        final isAvailable = isTimeSlotAvailable(slot) || _isForTesting(slot);

        return InkWell(
          onTap: isAvailable ? () {
            ref.read(selectedDateTimeProvider.notifier).setDateTime(slot);
          } : null,
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : isAvailable
                  ? Colors.green.shade50
                  : Colors.grey.shade100,
              border: Border.all(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : isAvailable
                    ? Colors.green.shade200
                    : Colors.grey.shade300,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${slot.hour.toString().padLeft(2, '0')}:${slot.minute.toString().padLeft(2, '0')}',
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<DateTime> generateTimeSlots(DateTime date) {
    final slots = <DateTime>[];
    final startTime = DateTime(date.year, date.month, date.day, 8, 0);
    final endTime = DateTime(date.year, date.month, date.day, 20, 0);

    var currentTime = startTime;
    while (currentTime.isBefore(endTime)) {
      slots.add(currentTime);
      currentTime = currentTime.add(const Duration(minutes: 15));
    }

    return slots;
  }

  bool isTimeSlotAvailable(DateTime slot) {
    final now = DateTime.now();
    return slot.isAfter(now) && slot.hour >= 8 && slot.hour < 20;
  }

  // Для тестирования: делаем доступными слоты на сегодня и завтра
  bool _isForTesting(DateTime slot) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    final slotDate = DateTime(slot.year, slot.month, slot.day);
    return slotDate == today || slotDate == tomorrow;
  }
}
