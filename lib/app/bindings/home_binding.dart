import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../data/services/api_service.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductService>(() => ProductService(), fenix: true);
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
