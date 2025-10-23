//routes.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/booking/presentation/pages/booking_page.dart';
import '../features/booking/presentation/pages/instructor_selection_page.dart';
import '../features/booking/presentation/pages/payment_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'booking',
        builder: (context, state) => const BookingPage(),
      ),
      GoRoute(
        path: '/instructors',
        name: 'instructors',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return InstructorSelectionPage(
            selectedDateTime: args['selectedDateTime'],
            service: args['service'],
            duration: args['duration'],
          );
        },
      ),
      GoRoute(
        path: '/payment',
        name: 'payment',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return PaymentPage(
            booking: args['booking'],
            instructor: args['instructor'],
          );
        },
      ),
    ],
  );
});