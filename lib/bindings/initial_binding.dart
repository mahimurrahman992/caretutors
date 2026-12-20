import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/category_controller.dart';
import '../controllers/product_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CartController(), permanent: true);
    Get.put(CategoryController(), permanent: true);
    Get.put(ProductController(), permanent: true);
  }
}
