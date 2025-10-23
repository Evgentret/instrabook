// features/booking/presentation/widgets/service_type_selector.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';
import '../../../../app/providers.dart';


class ServiceTypeSelector extends ConsumerWidget {
  const ServiceTypeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedServiceType = ref.watch(selectedServiceTypeProvider);

    return Row(
      children: [
        Expanded(
          child: _ServiceTypeButton(
            type: ServiceType.ski,
            label: '🎿 Лыжи',
            isSelected: selectedServiceType == ServiceType.ski,
            onSelected: () => ref.read(selectedServiceTypeProvider.notifier).setServiceType(ServiceType.ski),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ServiceTypeButton(
            type: ServiceType.snowboard,
            label: '🏂 Сноуборд',
            isSelected: selectedServiceType == ServiceType.snowboard,
            onSelected: () => ref.read(selectedServiceTypeProvider.notifier).setServiceType(ServiceType.snowboard),
          ),
        ),
      ],
    );
  }
}

class _ServiceTypeButton extends StatelessWidget {
  final ServiceType type;
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _ServiceTypeButton({
    required this.type,
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onSelected,
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.transparent,
        foregroundColor: isSelected ? Theme.of(context).primaryColor : Colors.black54,
        side: BorderSide(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade400,
          width: isSelected ? 2 : 1,
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}