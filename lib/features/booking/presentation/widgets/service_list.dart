import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instrabook/app/providers.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';

import 'service_accordion.dart';

class ServiceList extends ConsumerWidget {
  final List<Service> services;

  const ServiceList({required this.services});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedService = ref.watch(selectedServiceProvider);

    if (services.isEmpty) {
      return const Center(
        child: Text('Нет доступных услуг для выбранного типа'),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        final isSelected = selectedService?.id == service.id;

        return ServiceAccordion(
          service: service,
          isExpanded: isSelected,
          onTap: () {
            if (isSelected) {
              ref.read(selectedServiceProvider.notifier).setService(null);
              ref.read(selectedDurationProvider.notifier).setDuration(null);
            } else {
              ref.read(selectedServiceProvider.notifier).setService(service);
              ref.read(selectedDurationProvider.notifier).setDuration(null);
            }
          },
        );
      },
    );
  }
}
