// features/booking/presentation/pages/booking_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instrabook/features/booking/domain/models/service.dart';
import 'package:instrabook/features/booking/presentation/widgets/booking_controls.dart';
import 'package:instrabook/features/booking/presentation/widgets/next_button.dart';
import 'package:instrabook/features/booking/presentation/widgets/service_list.dart';
import 'package:instrabook/shared/widgets/responsive_layout.dart';
import '../../../../app/providers.dart';
import '../widgets/service_accordion.dart';
import '../widgets/time_slot_grid.dart';
import '../widgets/service_type_selector.dart';


class BookingPage extends ConsumerStatefulWidget {
  const BookingPage({super.key});

  @override
  ConsumerState<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<BookingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Бронирование инструктора'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: const ResponsiveLayout(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: BookingControls(),
            ),
            Expanded(
              flex: 3,
              child: TimeSlotGrid(),
            ),
          ],
        ),
      ),
    );
  }
}






