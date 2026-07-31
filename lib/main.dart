import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/services/auth_service.dart';
import 'app/services/cart_service.dart';
import 'app/data/providers/api_service.dart';
import 'app/routes/app_pages.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Global Services
  Get.put(ApiService());
  Get.put(AuthService());
  Get.put(CartService());

  runApp(const AlkarmoshiApp());
}

class AlkarmoshiApp extends StatelessWidget {
  const AlkarmoshiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "مطاعم القرموشي",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('ar'),
      fallbackLocale: const Locale('ar'),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    );
  }
}
