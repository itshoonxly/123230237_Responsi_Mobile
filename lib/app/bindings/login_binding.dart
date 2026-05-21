import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import '../data/services/auth_service.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthService>(() => AuthService(), fenix: true);
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
