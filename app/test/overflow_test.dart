import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:diabetes_app/screens/form_screen.dart';
import 'package:diabetes_app/theme/app_theme.dart';

void main() {
  for (final w in [320.0, 360.0, 411.0]) {
    testWidgets('form no overflow at width $w', (tester) async {
      tester.view.physicalSize = Size(w, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: const FormScreen()));
      await tester.enterText(find.byType(TextFormField).at(1), '170');
      await tester.enterText(find.byType(TextFormField).at(2), '70');
      await tester.pump();
      expect(find.text('24.2'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
