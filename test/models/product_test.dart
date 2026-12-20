import 'package:caretutors/models/product.dart';
import 'package:caretutors/models/product_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final productJson = {
    'id': 1,
    'title': 'Essence Mascara Lash Princess',
    'description': 'A popular mascara.',
    'category': 'beauty',
    'price': 9.99,
    'discountPercentage': 10.48,
    'rating': 2.56,
    'stock': 99,
    'brand': 'Essence',
    'thumbnail': 'https://cdn.dummyjson.com/thumbnail.webp',
    'images': ['https://cdn.dummyjson.com/1.webp', 'https://cdn.dummyjson.com/2.webp'],
  };

  group('Product.fromJson', () {
    test('parses every field from the API response', () {
      final product = Product.fromJson(productJson);

      expect(product.id, 1);
      expect(product.title, 'Essence Mascara Lash Princess');
      expect(product.brand, 'Essence');
      expect(product.price, 9.99);
      expect(product.discountPercentage, 10.48);
      expect(product.rating, 2.56);
      expect(product.stock, 99);
      expect(product.images.length, 2);
    });

    test('calculates the discounted price rounded to cents', () {
      final product = Product.fromJson(productJson);

      expect(product.hasDiscount, isTrue);
      expect(product.discountedPrice, 8.94);
    });

    test('handles integer numbers, a missing brand and no images', () {
      final product = Product.fromJson({
        'id': 7,
        'title': 'Apple',
        'category': 'groceries',
        'price': 2,
        'discountPercentage': 0,
        'rating': 4,
        'stock': 0,
        'thumbnail': 'https://cdn.dummyjson.com/apple.webp',
      });

      expect(product.price, 2.0);
      expect(product.brand, isNull);
      expect(product.brandOrCategory, 'groceries');
      expect(product.hasDiscount, isFalse);
      expect(product.discountedPrice, 2.0);
      expect(product.inStock, isFalse);
      expect(product.gallery, ['https://cdn.dummyjson.com/apple.webp']);
    });
  });

  test('ProductPage.fromJson reads products and total', () {
    final page = ProductPage.fromJson({
      'products': [productJson],
      'total': 194,
      'skip': 0,
      'limit': 10,
    });

    expect(page.products.single.id, 1);
    expect(page.total, 194);
  });
}
