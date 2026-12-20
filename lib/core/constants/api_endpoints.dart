class ApiEndpoints {
  ApiEndpoints._();

  static const String products = '/products';
  static const String search = '/products/search';
  static const String categories = '/products/categories';
  static const String addCart = '/carts/add';

  static String category(String slug) => '/products/category/$slug';

  static String productDetails(int id) => '/products/$id';
}
