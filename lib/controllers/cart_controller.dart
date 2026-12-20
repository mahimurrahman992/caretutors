import 'package:get/get.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/storage_service.dart';

class CartController extends GetxController {
  final StorageService _storage = StorageService.to;

  final RxList<CartItem> items = <CartItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(_storage.getCart().map(CartItem.fromJson));
    ever(items, (_) => _storage.saveCart(items.map((item) => item.toJson()).toList()));
  }

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.lineTotal);

  bool addToCart(Product product) {
    final alreadyInCart = items.any((item) => item.productId == product.id);
    if (alreadyInCart) return _changeQuantity(product.id, 1);
    if (!product.inStock) return false;

    items.add(CartItem.fromProduct(product));
    return true;
  }

  void increment(int productId) => _changeQuantity(productId, 1);

  void decrement(int productId) => _changeQuantity(productId, -1);

  void remove(int productId) => items.removeWhere((item) => item.productId == productId);

  void clear() => items.clear();

  bool _changeQuantity(int productId, int change) {
    final index = items.indexWhere((item) => item.productId == productId);
    if (index == -1) return false;

    final item = items[index];
    final newQuantity = item.quantity + change;
    if (newQuantity < 1 || newQuantity > item.stock) return false;

    items[index] = item.copyWith(quantity: newQuantity);
    return true;
  }
}
