
import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

class AppLinksDeepLink {
  // Singleton
  AppLinksDeepLink._privateConstructor();
  static final AppLinksDeepLink _instance = AppLinksDeepLink._privateConstructor();
  static AppLinksDeepLink get instance => _instance;

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  /// Initialize deep links
  void onInit() {
    initDeepLinks();
  }

  Future<void> initDeepLinks() async {
    try {
      // Cold start link
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        _handleDeepLink(Uri.parse(initialLink.toString()));
      }

      // Warm start / foreground link// App in running state
      _linkSubscription = _appLinks.uriLinkStream.listen(
            (uri) {
          _handleDeepLink(uri);
        },
        onError: (err) {
          debugPrint('Error in deep link stream: $err');
        },
      );
    } catch (e) {
      debugPrint('Failed to initialize deep links: $e');
    }
  }

  /// Handle deep link
  void _handleDeepLink(Uri uri) {
    debugPrint('Deep link received: $uri');

    // Navigate to ProductDetailsPage with 'id' parameter
    final productId = uri.queryParameters['id'];
    if (productId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Use navigator key if needed; here context is passed via root navigator
        navigatorKey.currentState?.pushNamed(
          '/product',
          arguments: productId,
        );
      });
    }
  }

  /// Dispose subscription when app closes
  void dispose() {
    _linkSubscription?.cancel();
  }
}

// Global navigator key for navigation from anywhere
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


//For Testing use this command in terminal to show url
//& "C:\Users\ADMIN\AppData\Local\Android\Sdk\platform-tools\adb.exe" shell am start -a android.intent.action.VIEW -d "https://example.com/product?id=456" -n com.example.deep_linking/.MainActivity