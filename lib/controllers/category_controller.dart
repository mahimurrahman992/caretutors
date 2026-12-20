import 'package:get/get.dart';

import '../core/constants/api_endpoints.dart';
import '../core/enums/view_status.dart';
import '../models/category.dart';
import '../services/api_service.dart';

class CategoryController extends GetxController {
  final ApiService _api = ApiService.to;

  final RxList<Category> categories = <Category>[].obs;
  final Rx<ViewStatus> status = ViewStatus.loading.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    status.value = ViewStatus.loading;

    final data = await _api.getWithoutAuth(url: ApiEndpoints.categories, showError: false);
    if (data is! List) {
      status.value = ViewStatus.error;
      return;
    }

    categories.assignAll(data.map((item) => Category.fromJson(Map<String, dynamic>.from(item))));
    status.value = ViewStatus.success;
  }

  void reloadIfFailed() {
    if (status.value == ViewStatus.error) loadCategories();
  }
}
