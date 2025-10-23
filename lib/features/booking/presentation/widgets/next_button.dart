import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:instrabook/app/providers.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';

class NextButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedService = ref.watch(selectedServiceProvider);
    final selectedDuration = ref.watch(selectedDurationProvider);
    final selectedDateTime = ref.watch(selectedDateTimeProvider);

    final isButtonEnabled = selectedService != null && selectedDuration != null;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isButtonEnabled ? () {
          final args = {
            'selectedDateTime': selectedDateTime,
            'service': selectedService!,
            'duration': selectedDuration!, // Используем выбранную продолжительность
          };
          context.pushNamed('instructors', extra: args);
        } : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isButtonEnabled
              ? Theme.of(context).primaryColor
              : Colors.grey.shade400,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: Text(
          _getButtonText(selectedService, selectedDuration),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  String _getButtonText(Service? service, Duration? duration) {
    if (service == null) return 'Выберите услугу';
    if (duration == null) return 'Выберите продолжительность';
    return 'Выбрать инструктора';
  }
}