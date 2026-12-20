import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/category_controller.dart';
import '../controllers/checkout_controller.dart';
import '../controllers/product_controller.dart';
import '../controllers/theme_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController(), permanent: true);
    Get.put(CartController(), permanent: true);
    Get.put(CategoryController(), permanent: true);
    Get.put(ProductController(), permanent: true);
    Get.lazyPut(() => CheckoutController(), fenix: true);
  }
}
