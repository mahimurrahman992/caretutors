import 'package:caretutors/core/enums/view_status.dart';
import 'package:caretutors/core/theme/app_theme.dart';
import 'package:caretutors/widgets/cart/quantity_stepper.dart';
import 'package:caretutors/widgets/product/catalog_status_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Widget wrap(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (context, _) => MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  testWidgets('offline state shows a Retry button that calls back', (tester) async {
    var retried = 0;

    await tester.pumpWidget(wrap(
      CatalogStatusView(
        status: ViewStatus.noInternet,
        errorMessage: '',
        searchQuery: '',
        onRetry: () => retried++,
        onClearSearch: () {},
      ),
    ));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('You are offline'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, 1);
  });

  testWidgets('empty search state offers to clear the search', (tester) async {
    var cleared = false;

    await tester.pumpWidget(wrap(
      CatalogStatusView(
        status: ViewStatus.empty,
        errorMessage: '',
        searchQuery: 'xyz',
        onRetry: () {},
        onClearSearch: () => cleared = true,
      ),
    ));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('No matches'), findsOneWidget);
    await tester.tap(find.text('Clear search'));
    expect(cleared, isTrue);
  });

  testWidgets('quantity stepper shows the quantity and blocks going below one', (tester) async {
    var increments = 0;
    var decrements = 0;

    await tester.pumpWidget(wrap(
      QuantityStepper(
        quantity: 1,
        onIncrement: () => increments++,
        onDecrement: () => decrements++,
      ),
    ));

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump(const Duration(milliseconds: 300));

    expect(increments, 1);
    expect(decrements, 0);
  });
}
