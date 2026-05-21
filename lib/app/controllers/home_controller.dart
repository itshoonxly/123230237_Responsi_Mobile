import 'package:get/get.dart';
import '../data/services/api_service.dart';

class HomeController extends GetxController {
  final ProductService _productService = Get.find<ProductService>();

  final RxList<Map<String, dynamic>> shows = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> filteredShows =
      <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentPage = 0.obs;
  final RxBool hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShows();
  }

  Future<void> fetchShows({bool refresh = false}) async {
    if (refresh) {
      currentPage.value = 0;
      shows.clear();
      filteredShows.clear();
      hasMore.value = true;
    }

    if (!hasMore.value) return;
    if (isLoading.value || isLoadingMore.value) return;

    if (shows.isEmpty) {
      isLoading.value = true;
    } else {
      isLoadingMore.value = true;
    }

    hasError.value = false;

    try {
      final data = await _productService.fetchproducts(productID: currentPage.value);
      if (data.isEmpty) {
        hasMore.value = false;
      } else {
        shows.addAll(data);
        filteredShows.addAll(data);
        currentPage.value++;
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  @override
  Future<void> refresh() async {
    await fetchShows(refresh: true);
  }
}
