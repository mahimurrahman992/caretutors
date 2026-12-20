class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.thumbnail,
    required this.images,
    this.brand,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String thumbnail;
  final List<String> images;
  final String? brand;

  bool get hasDiscount => discountPercentage >= 1;

  double get discountedPrice => hasDiscount ? (price * (100 - discountPercentage)).round() / 100 : price;

  bool get inStock => stock > 0;

  String get brandOrCategory => brand ?? category.replaceAll('-', ' ');

  String get heroTag => 'product-image-$id';

  List<String> get gallery => images.isEmpty ? [thumbnail] : images;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List?)?.map((image) => image.toString()).toList() ?? [],
      brand: json['brand'] as String?,
    );
  }
}
