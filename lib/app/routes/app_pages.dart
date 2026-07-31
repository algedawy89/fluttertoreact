import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/home/home_view.dart';
import '../modules/home/home_binding.dart';
import '../modules/branch_details/branch_details_view.dart';
import '../modules/branch_details/branch_details_binding.dart';
import '../modules/meals/meals_view.dart';
import '../modules/meals/meals_binding.dart';
import '../modules/cart/cart_view.dart';
import '../modules/cart/cart_binding.dart';
import '../modules/auth/login_view.dart';
import '../modules/map/in_app_map_view.dart';
import '../modules/splash/splash_view.dart';
import '../modules/splash/splash_binding.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.BRANCH_DETAILS,
      page: () => const BranchDetailsView(),
      binding: BranchDetailsBinding(),
    ),
    GetPage(
      name: Routes.MEALS,
      page: () => const MealsView(),
      binding: MealsBinding(),
    ),
    GetPage(
      name: Routes.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
    ),
    GetPage(
      name: Routes.MAP,
      page: () => const InAppMapView(),
    ),
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
  ];
}
