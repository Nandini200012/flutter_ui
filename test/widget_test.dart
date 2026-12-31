import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_ui/main.dart';

void main() {
  testWidgets('Home renders Purchase breakup card on mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    expect(find.text('Purchase breakup by year'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home renders Purchase breakup card on tablet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    expect(find.text('Purchase breakup by year'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
