import 'package:deep_linking/screen/product_detail_page.dart';
import 'package:go_router/go_router.dart';
import '../main.dart';
final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomePage(),
    ),
    // GoRoute(
    //   path: '/welcome',
    //   builder: (_, __) => const WelcomePage(),
    // ),
    GoRoute(
      path: '/product/:id',
      builder: (_, state) {
        final id = state.pathParameters['id']!;
        return ProductDetailsPage(productId: id);
      },
    ),
    // GoRoute(
    //   path: '/promo/:code',
    //   builder: (_, state) {
    //     final code = state.pathParameters['code']!;
    //     return PromoPage(code: code);
    //   },
    // ),
  ],
);
