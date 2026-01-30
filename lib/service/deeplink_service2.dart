import 'dart:async';
import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Production-ready Deep Link Service (GoRouter safe)
class DeepLinkService {
  DeepLinkService._();

  static final DeepLinkService instance = DeepLinkService._();

  late final AppLinks _appLinks;
  StreamSubscription<Uri>? _subscription;

  /// GoRouter instance (inject from main)
  late GoRouter _router;

  /// Call this ONCE from main()
  void init({ required GoRouter router }) {
    _router = router;
    _appLinks = AppLinks();
    _initDeepLinks();
  }
  Future<void> _initDeepLinks() async {
    try {
      /// Cold start (app terminated)
      final Uri? initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        log('Cold start deep link: $initialUri');
        _handleUri(initialUri);
      }

      ///Warm / background state
      _subscription = _appLinks.uriLinkStream.listen(
            (Uri uri) {
          log('Warm deep link: $uri');
          _handleUri(uri);
        },
        onError: (error) {
          log('Deep link error: $error');
        },
      );
    } catch (e) {
      log('Deep link init failed: $e');
    }
  }

  /// MAIN ROUTE HANDLER
  void _handleUri(Uri uri) {
    /// Delay navigation until first frame (GoRouter safe)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final String path = uri.path;
      final Map<String, String> query = uri.queryParameters;

      log('Path: $path');
      log('Query: $query');

      /// ===== ROUTING RULES =====

      /// https://example.com/welcome
      if (path == '/welcome') {
        _router.go('/welcome');
        return;
      }

      /// https://example.com/product?id=123
      if (path == '/product' && query.containsKey('id')) {
        _router.go('/product/${query['id']}');
        return;
      }

      /// https://example.com/profile/45
      if (path.startsWith('/profile/')) {
        _router.go(path);
        return;
      }

      /// https://example.com/promo?code=ABC
      if (path == '/promo' && query.containsKey('code')) {
        _router.go('/promo/${query['code']}');
        return;
      }

      /// Default fallback
      _router.go('/');
    });
  }

  void dispose() {
    _subscription?.cancel();
  }
}
