import 'package:flutter/material.dart';

import '../../core/enums/view_status.dart';
import '../common/status_view.dart';

class CatalogStatusView extends StatelessWidget {
  const CatalogStatusView({
    super.key,
    required this.status,
    required this.errorMessage,
    required this.searchQuery,
    required this.onRetry,
    required this.onClearSearch,
  });

  final ViewStatus status;
  final String errorMessage;
  final String searchQuery;
  final VoidCallback onRetry;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    if (status == ViewStatus.noInternet) {
      return StatusView(
        icon: Icons.wifi_off_rounded,
        title: 'You are offline',
        message: 'Check your internet connection and try again.',
        actionLabel: 'Retry',
        onAction: onRetry,
      );
    }

    if (status == ViewStatus.error) {
      return StatusView(
        icon: Icons.cloud_off_rounded,
        title: 'Something went wrong',
        message: errorMessage.isEmpty ? 'We could not load products right now.' : errorMessage,
        actionLabel: 'Retry',
        onAction: onRetry,
      );
    }

    if (searchQuery.isNotEmpty) {
      return StatusView(
        icon: Icons.search_off_rounded,
        title: 'No matches',
        message: 'We could not find anything for “$searchQuery”. Try a different word.',
        actionLabel: 'Clear search',
        onAction: onClearSearch,
      );
    }

    return StatusView(
      icon: Icons.inventory_2_outlined,
      title: 'Nothing here yet',
      message: 'There are no products in this category right now.',
      actionLabel: 'Refresh',
      onAction: onRetry,
    );
  }
}
