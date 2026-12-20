import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants/api_endpoints.dart';
import '../core/constants/app_constants.dart';
import '../core/enums/view_status.dart';
import '../core/utils/app_snackbar.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/product_page.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {
  final ApiService _api = ApiService.to;
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();

  final RxList<Product> products = <Product>[].obs;
  final Rx<ViewStatus> status = ViewStatus.loading.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool loadMoreFailed = false.obs;
  final RxInt total = 0.obs;
  final RxString searchQuery = ''.obs;
  final Rxn<Category> selectedCategory = Rxn<Category>();

  Timer? _debounce;
  int _requestId = 0;

  bool get hasMore => products.length < total.value;

  String get headerTitle {
    if (searchQuery.value.isNotEmpty) return '“${searchQuery.value}”';
    return selectedCategory.value?.name ?? 'All products';
  }

  String get _endpoint {
    if (searchQuery.value.isNotEmpty) return ApiEndpoints.search;
    final category = selectedCategory.value;
    if (category != null) return ApiEndpoints.category(category.slug);
    return ApiEndpoints.products;
  }

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    loadProducts();
  }

  void onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(AppConstants.searchDebounce, () => _applySearch(value));
  }

  void clearSearch() {
    _debounce?.cancel();
    searchController.clear();
    _applySearch('');
  }

  void _applySearch(String value) {
    final query = value.trim();
    if (query == searchQuery.value) return;
    searchQuery.value = query;
    if (query.isNotEmpty) selectedCategory.value = null;
    loadProducts();
  }

  void selectCategory(Category? category) {
    if (category?.slug == selectedCategory.value?.slug && searchQuery.value.isEmpty) return;
    _debounce?.cancel();
    searchController.clear();
    searchQuery.value = '';
    selectedCategory.value = category;
    loadProducts();
  }

  Future<void> refreshProducts() => loadProducts(showLoader: false);

  Future<void> loadProducts({bool showLoader = true}) async {
    final requestId = ++_requestId;
    if (showLoader) {
      if (scrollController.hasClients) scrollController.jumpTo(0);
      status.value = ViewStatus.loading;
    }
    isLoadingMore.value = false;
    loadMoreFailed.value = false;

    final page = await _fetchPage(skip: 0);
    if (requestId != _requestId) return;

    if (page == null) {
      if (!showLoader && status.value == ViewStatus.success) {
        AppSnackbar.show('Could not refresh', _api.errorMessage.value, isError: true);
        return;
      }
      errorMessage.value = _api.errorMessage.value;
      status.value = _api.noInternet.value ? ViewStatus.noInternet : ViewStatus.error;
      return;
    }

    products.assignAll(page.products);
    total.value = page.total;
    status.value = products.isEmpty ? ViewStatus.empty : ViewStatus.success;
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore || status.value != ViewStatus.success) return;

    final requestId = _requestId;
    isLoadingMore.value = true;
    loadMoreFailed.value = false;

    final page = await _fetchPage(skip: products.length);
    if (requestId != _requestId) return;

    isLoadingMore.value = false;
    if (page == null) {
      loadMoreFailed.value = true;
      return;
    }

    products.addAll(page.products);
    total.value = page.total;
  }

  Future<ProductPage?> _fetchPage({required int skip}) async {
    final isSearching = searchQuery.value.isNotEmpty;
    final data = await _api.getWithoutAuth(
      url: _endpoint,
      query: {
        'limit': AppConstants.pageSize,
        'skip': skip,
        if (isSearching) 'q': searchQuery.value,
      },
      showError: false,
    );
    if (data is! Map) return null;
    return ProductPage.fromJson(Map<String, dynamic>.from(data));
  }

  void _onScroll() {
    if (loadMoreFailed.value) return;
    final position = scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 400) loadMore();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    scrollController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
