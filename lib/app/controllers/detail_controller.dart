import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../data/models/favorite_product.dart';
import '../data/services/api_service.dart';
import '../controllers/favorite_controller.dart';

class DetailController extends GetxController {
  final ProductService _productService = Get.find<ProductService>();

  final Rx<Map<String, dynamic>?> product = Rx<Map<String, dynamic>?>(null);
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isFavorite = false.obs;

  late Box<FavoriteProduct> _favoritesBox;

  @override
  void onInit() {
    super.onInit();
    _favoritesBox = Hive.box<FavoriteProduct>('favorites');
    final args = Get.arguments;
    if (args != null) {
      if (args is Map<String, dynamic>) {
        product.value = args;
        _checkFavorite(args['id']);
        // Fetch full detail from API
        fetchDetail(args['id']);
      } else if (args is int) {
        fetchDetail(args);
      }
    }
  }

  Future<void> fetchDetail(int id) async {
    isLoading.value = true;
    hasError.value = false;
    try {
      final data = await _productService.fetchproductDetail(id);
      product.value = data;
      _checkFavorite(id);
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void _checkFavorite(int id) {
    isFavorite.value = _favoritesBox.containsKey(id);
  }

  void toggleFavorite() {
    final currentProduct = product.value;
    if (currentProduct == null) return;

    final id = currentProduct['id'] as int;

    if (isFavorite.value) {
      _favoritesBox.delete(id);
      isFavorite.value = false;
      Get.snackbar(
        'Dihapus dari Favorit',
        '${currentProduct['name']} dihapus dari favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      final favoriteProduct = FavoriteProduct.fromJson(currentProduct);
      _favoritesBox.put(id, favoriteProduct);
      isFavorite.value = true;
      Get.snackbar(
        'Ditambahkan ke Favorit',
        '${currentProduct['name']} ditambahkan ke favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
    if (Get.isRegistered<FavoriteController>()) {
      Get.find<FavoriteController>().refresh();
    }
  }
}
