import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instrabook/app/providers.dart';
import 'package:instrabook/core/utils/time_utils.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';
import 'package:flutter/material.dart';

class ServiceAccordion extends ConsumerWidget {
  final Service service;
  final bool isExpanded;
  final VoidCallback onTap;

  const ServiceAccordion({
    required this.service,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDuration = ref.watch(selectedDurationProvider);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isExpanded ? Theme.of(context).primaryColor : Colors.grey.shade300,
          width: isExpanded ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          // Заголовок аккордеона
          ListTile(
            leading: Icon(
              service.type == ServiceType.ski ? Icons.downhill_skiing : Icons.snowboarding,
              color: isExpanded ? Theme.of(context).primaryColor : Colors.grey,
            ),
            title: Text(
              service.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: isExpanded ? Theme.of(context).primaryColor : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              service.description,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: isExpanded ? Theme.of(context).primaryColor : Colors.grey,
            ),
            onTap: onTap,
          ),
          // Контент аккордеона
          if (isExpanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Выберите продолжительность:',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: service.pricing.entries.map((entry) {
                      final duration = entry.key;
                      final price = entry.value;
                      final isDurationSelected = selectedDuration == duration;

                      return ChoiceChip(
                        label: Text(
                          '${formatDuration(duration)} - ${price.toInt()} руб.',
                          style: TextStyle(
                            color: isDurationSelected ? Colors.white : null,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        selected: isDurationSelected,
                        onSelected: (selected) {
                          if (selected) {
                            ref.read(selectedDurationProvider.notifier).setDuration(duration);
                          } else {
                            ref.read(selectedDurationProvider.notifier).setDuration(null);
                          }
                        },
                        selectedColor: Theme.of(context).primaryColor,
                        backgroundColor: Colors.grey.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  if (selectedDuration != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Итого:',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${service.getPriceForDuration(selectedDuration).toInt()} руб.',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

}