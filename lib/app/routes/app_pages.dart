import 'package:get/get.dart';
import '../bindings/login_binding.dart';
import '../bindings/detail_binding.dart';
import '../bindings/main_binding.dart';
import '../ui/pages/login_page.dart';
import '../ui/pages/detail_page.dart';
import '../ui/pages/main_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainPage(),
      binding: MainBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: Routes.DETAIL,
      page: () => const DetailPage(),
      binding: DetailBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 280),
    ),
  ];
}
