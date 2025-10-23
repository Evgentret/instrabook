import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instrabook/app/providers.dart';
import 'package:instrabook/features/booking/presentation/widgets/next_button.dart';
import 'package:instrabook/features/booking/presentation/widgets/service_list.dart';
import 'package:instrabook/features/booking/presentation/widgets/service_type_selector.dart';

class BookingControls extends ConsumerWidget {
  const BookingControls();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedServiceType = ref.watch(selectedServiceTypeProvider);

    final servicesAsync = ref.watch(servicesProvider(selectedServiceType));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(right: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Выберите услугу',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          const ServiceTypeSelector(),
          const SizedBox(height: 24),
          Text(
            'Доступные услуги:',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: servicesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Theme.of(context).colorScheme.error,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Ошибка загрузки услуг',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              data: (services) => ServiceList(services: services),
            ),
          ),
          const SizedBox(height: 16),
          NextButton(),
        ],
      ),
    );
  }
}