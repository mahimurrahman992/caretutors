import 'package:get/get.dart';

import '../core/constants/api_endpoints.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductDetailsController extends GetxController {
  ProductDetailsController(Product initialProduct) : product = initialProduct.obs;

  final ApiService _api = ApiService.to;
  final Rx<Product> product;

  @override
  void onInit() {
    super.onInit();
    loadDetails();
  }

  Future<void> loadDetails() async {
    final data = await _api.getWithoutAuth(
      url: ApiEndpoints.productDetails(product.value.id),
      showError: false,
    );
    if (data is Map) product.value = Product.fromJson(Map<String, dynamic>.from(data));
  }
}
