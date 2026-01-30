import 'package:deep_linking/router/app_router.dart';
import 'package:deep_linking/screen/product_detail_page.dart';
import 'package:deep_linking/service/deeplink_service.dart';
import 'package:deep_linking/service/deeplink_service2.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize deep links (singleton)
 AppLinksDeepLink.instance.onInit();

  //Deeplink Service2
 // DeepLinkService.instance.init(router: router);

  runApp(MyApp());
}
// Global navigator key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //for deeplink service2
      // MaterialApp.router(

       // routerConfig: router,
      // );
      title: 'Deep Linking Demo',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,// set navigator key
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      onGenerateRoute: (settings) {
        if (settings.name == '/product') {
          final productId = settings.arguments as String?;
          return MaterialPageRoute(
            builder: (context) => ProductDetailsPage(productId: productId),
          );
        }
        return null;
      },
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Text(
          'Use adb to test deep links:\nhttps://example.com/product?id=123',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}