import 'product.dart';

class CartItem {
  const CartItem({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.unitPrice,
    required this.stock,
    required this.quantity,
  });

  final int productId;
  final String title;
  final String thumbnail;
  final double unitPrice;
  final int stock;
  final int quantity;

  double get lineTotal => unitPrice * quantity;

  factory CartItem.fromProduct(Product product) {
    return CartItem(
      productId: product.id,
      title: product.title,
      thumbnail: product.thumbnail,
      unitPrice: product.discountedPrice,
      stock: product.stock,
      quantity: 1,
    );
  }

  CartItem copyWith({int? quantity}) {
    return CartItem(
      productId: productId,
      title: title,
      thumbnail: thumbnail,
      unitPrice: unitPrice,
      stock: stock,
      quantity: quantity ?? this.quantity,
    );
  }
}
