import 'product.dart';

class ProductPage {
  const ProductPage({required this.products, required this.total});

  final List<Product> products;
  final int total;

  factory ProductPage.fromJson(Map<String, dynamic> json) {
    final items = json['products'] as List? ?? [];
    return ProductPage(
      products: items.map((item) => Product.fromJson(Map<String, dynamic>.from(item))).toList(),
      total: (json['total'] as num?)?.toInt() ?? 0,
    );
  }
}
