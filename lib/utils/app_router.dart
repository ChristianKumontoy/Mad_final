import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/seat_selection_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/ticket_screen.dart';
import '../screens/history_screen.dart';
import '../screens/notifications_screen.dart';
// Import all_movies_screen sudah dihapus dari sini

final goRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    // Blok GoRoute untuk '/all-movies' sudah dihapus dari sini
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) {
        final movieId = state.pathParameters['id']!;
        return MovieDetailScreen(movieId: movieId);
      },
    ),
    GoRoute(
      path: '/seat',
      builder: (context, state) => const SeatSelectionScreen(),
    ),
    GoRoute(
      path: '/payment',
      builder: (context, state) => const PaymentScreen(),
    ),
    GoRoute(
      path: '/ticket',
      builder: (context, state) => const TicketScreen(),
    ),
  ],
);