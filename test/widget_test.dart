import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newtheme/src/app.dart';

void main() {
  testWidgets('HomePage shows Transform.rotate example and navigates via named route',
      (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Home Page'), findsOneWidget);
    expect(find.text('Transform.rotate Misoli'), findsOneWidget);
    expect(find.text('45°'), findsOneWidget);

    await tester.tap(find.text('+45° aylantir'));
    await tester.pump();
    expect(find.text('90°'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Batafsil sahifa'));
    await tester.pumpAndSettle();
    expect(find.text('Transform.rotate Misoli'), findsOneWidget);
    expect(find.text('Aylanish markazi (alignment)'), findsOneWidget);
  });
}
