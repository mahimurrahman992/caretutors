import 'package:get/get.dart';

import '../core/constants/api_endpoints.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/app_snackbar.dart';
import '../services/api_service.dart';
import 'cart_controller.dart';

class CheckoutController extends GetxController {
  final ApiService _api = ApiService.to;
  final CartController _cart = Get.find<CartController>();

  double lastOrderTotal = 0;
  int lastOrderItemCount = 0;

  double get subtotal => _cart.subtotal;

  double get deliveryCharge => AppConstants.deliveryCharge;

  double get total => subtotal + deliveryCharge;

  Future<bool> placeOrder() async {
    final response = await _api.postWithoutAuth(
      url: ApiEndpoints.addCart,
      body: {
        'userId': 1,
        'products': _cart.items.map((item) => {'id': item.productId, 'quantity': item.quantity}).toList(),
      },
      showError: false,
    );

    if (response == null) {
      AppSnackbar.show('Order not placed', _api.errorMessage.value, isError: true);
      return false;
    }

    lastOrderTotal = total;
    lastOrderItemCount = _cart.itemCount;
    _cart.clear();
    return true;
  }
}
