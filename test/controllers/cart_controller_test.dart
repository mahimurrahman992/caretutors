import 'package:caretutors/controllers/cart_controller.dart';
import 'package:caretutors/models/cart_item.dart';
import 'package:caretutors/models/product.dart';
import 'package:caretutors/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

Product buildProduct({required int id, required double price, int stock = 5, double discount = 0}) {
  return Product(
    id: id,
    title: 'Product $id',
    description: '',
    category: 'test',
    price: price,
    discountPercentage: discount,
    rating: 4,
    stock: stock,
    thumbnail: '',
    images: const [],
  );
}

void main() {
  late CartController cart;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    Get.testMode = true;
    SharedPreferences.setMockInitialValues({});
    await Get.putAsync(() => StorageService().init());
    cart = Get.put(CartController());
  });

  tearDown(Get.reset);

  test('subtotal and item count add up line totals', () {
    cart.addToCart(buildProduct(id: 1, price: 10));
    cart.addToCart(buildProduct(id: 1, price: 10));
    cart.addToCart(buildProduct(id: 2, price: 9.99, discount: 10.48));

    expect(cart.items.length, 2);
    expect(cart.itemCount, 3);
    expect(cart.subtotal, closeTo(28.94, 0.001));
  });

  test('quantity stays between 1 and the available stock', () {
    final product = buildProduct(id: 3, price: 4, stock: 2);
    cart.addToCart(product);

    cart.decrement(3);
    expect(cart.items.single.quantity, 1);

    cart.increment(3);
    cart.increment(3);
    expect(cart.items.single.quantity, 2);
    expect(cart.addToCart(product), isFalse);
  });

  test('out of stock products cannot be added', () {
    expect(cart.addToCart(buildProduct(id: 4, price: 1, stock: 0)), isFalse);
    expect(cart.items, isEmpty);
  });

  test('remove and clear empty the cart', () {
    cart.addToCart(buildProduct(id: 5, price: 3));
    cart.addToCart(buildProduct(id: 6, price: 3));

    cart.remove(5);
    expect(cart.items.map((item) => item.productId), [6]);

    cart.clear();
    expect(cart.subtotal, 0);
  });

  test('cart is restored from storage on start', () async {
    cart.addToCart(buildProduct(id: 7, price: 12.5));
    cart.increment(7);
    await Future<void>.delayed(Duration.zero);

    Get.delete<CartController>();
    final restored = Get.put(CartController());

    expect(restored.items.single.productId, 7);
    expect(restored.items.single.quantity, 2);
    expect(restored.subtotal, 25);
  });

  test('CartItem survives a JSON round trip', () {
    const item = CartItem(productId: 9, title: 'Lamp', thumbnail: 'url', unitPrice: 19.99, stock: 4, quantity: 3);
    final copy = CartItem.fromJson(item.toJson());

    expect(copy.productId, 9);
    expect(copy.quantity, 3);
    expect(copy.lineTotal, closeTo(59.97, 0.001));
  });
}
