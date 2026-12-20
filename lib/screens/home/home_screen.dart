import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/category_controller.dart';
import '../../controllers/product_controller.dart';
import '../../core/enums/view_status.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/cart/cart_badge_button.dart';
import '../../widgets/common/brand_title.dart';
import '../../widgets/common/theme_toggle_button.dart';
import '../../widgets/product/catalog_header.dart';
import '../../widgets/product/catalog_status_view.dart';
import '../../widgets/product/category_chip_bar.dart';
import '../../widgets/product/load_more_footer.dart';
import '../../widgets/product/product_grid_shimmer.dart';
import '../../widgets/product/product_search_field.dart';
import '../../widgets/product/product_sliver_grid.dart';
import '../cart/cart_screen.dart';
import '../product_details/product_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();
    final categoryController = Get.find<CategoryController>();

    return Scaffold(
      appBar: AppBar(
        title: const BrandTitle(),
        actions: [
          const ThemeToggleButton(),
          SizedBox(width: 10.w),
          CartBadgeButton(onTap: () => Get.to(() => const CartScreen())),
          SizedBox(width: 16.w),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 12.h),
            child: ProductSearchField(
              controller: productController.searchController,
              onChanged: productController.onSearchChanged,
              onClear: productController.clearSearch,
            ),
          ),
          Obx(
            () => CategoryChipBar(
              categories: categoryController.categories.toList(),
              selectedSlug: productController.selectedCategory.value?.slug,
              isLoading: categoryController.status.value == ViewStatus.loading,
              onSelected: productController.selectCategory,
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.surface(context),
              onRefresh: () async {
                categoryController.reloadIfFailed();
                await productController.refreshProducts();
              },
              child: Obx(() {
                final status = productController.status.value;

                return CustomScrollView(
                  controller: productController.scrollController,
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      sliver: SliverToBoxAdapter(
                        child: CatalogHeader(
                          title: productController.headerTitle,
                          count: status == ViewStatus.success ? productController.total.value : null,
                        ),
                      ),
                    ),
                    if (status == ViewStatus.loading)
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        sliver: const ProductGridShimmer(),
                      ),
                    if (status == ViewStatus.success) ...[
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        sliver: ProductSliverGrid(
                          products: productController.products.toList(),
                          onProductTap: (product) => Get.to(() => ProductDetailsScreen(initialProduct: product)),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: LoadMoreFooter(
                          isLoading: productController.isLoadingMore.value,
                          hasError: productController.loadMoreFailed.value,
                          hasMore: productController.hasMore,
                          onRetry: productController.loadMore,
                        ),
                      ),
                    ],
                    if (status != ViewStatus.loading && status != ViewStatus.success)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: CatalogStatusView(
                          status: status,
                          errorMessage: productController.errorMessage.value,
                          searchQuery: productController.searchQuery.value,
                          onClearSearch: productController.clearSearch,
                          onRetry: () {
                            categoryController.reloadIfFailed();
                            productController.loadProducts();
                          },
                        ),
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
