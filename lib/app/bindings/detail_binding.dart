import 'package:get/get.dart';
import '../controllers/detail_controller.dart';
import '../data/services/api_service.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductService>(() => ProductService(), fenix: true);
    Get.lazyPut<DetailController>(() => DetailController());
  }
}
