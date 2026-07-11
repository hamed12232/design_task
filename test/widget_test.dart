import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:design_task/app/app.dart';
import 'package:design_task/core/di/injection_container.dart';
import 'package:design_task/features/home/presentation/widgets/categories_list.dart';
import 'package:design_task/features/home/presentation/widgets/may_love_list.dart';
import 'package:design_task/features/home/presentation/widgets/most_order_list.dart';
import 'package:design_task/features/home/presentation/widgets/promo_slider.dart';
import 'package:design_task/features/home/presentation/widgets/reorder_list.dart';
import 'package:design_task/features/home/presentation/widgets/search_bar_widget.dart';

void main() {
  testWidgets('home screen renders core sections', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    configureDependencies();
    await tester.pumpWidget(const DesignTaskApp());
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.byType(SearchBarWidget), findsOneWidget);
    expect(find.byType(PromoSlider), findsOneWidget);
    expect(find.byType(CategoriesList), findsOneWidget);
    expect(find.byType(ReorderList), findsOneWidget);
    expect(find.byType(MostOrderList), findsOneWidget);
    expect(find.byType(MayLoveList), findsOneWidget);
  });
}
