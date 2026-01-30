import 'package:deep_linking/screen/product_detail_page.dart';
import 'package:deep_linking/screen/welcome_screen.dart';
import 'package:go_router/go_router.dart';
import '../screen/home_screen.dart';
final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomePage(),
    ),
    GoRoute(
      path: '/welcome',
      builder: (_, __) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (_, state) {
        final id = state.pathParameters['id']!;
        return ProductDetailsPage(productId: id);
      },
    ),
  ],
);
