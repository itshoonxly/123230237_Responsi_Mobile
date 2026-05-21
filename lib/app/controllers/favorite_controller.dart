import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../data/models/favorite_product.dart';

class FavoriteController extends GetxController {
  late Box<FavoriteProduct> _favoritesBox;
  final RxList<FavoriteProduct> favorites = <FavoriteProduct>[].obs;

  @override
  void onInit() {
    super.onInit();
    _favoritesBox = Hive.box<FavoriteProduct>('favorites');
    _loadFavorites();
  }

  @override
  void refresh() {
    _loadFavorites();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void _loadFavorites() {
    favorites.assignAll(_favoritesBox.values.toList());
  }

  void removeFavorite(int id) {
    _favoritesBox.delete(id);
    _loadFavorites();
    Get.snackbar(
      'Dihapus',
      'Produuct dihapus dari favorit',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  bool isFavorite(int id) {
    return _favoritesBox.containsKey(id);
  }
}
