import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculator_ap/main.dart';

void main() {
  testWidgets('2 + 2 = 4', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byKey(const Key('first')), '2');
    await tester.enterText(find.byKey(const Key('second')), '2');
    await tester.tap(find.text('+'));
    await tester.pump();

    expect(find.text('Result: 4'), findsOneWidget);
  });

  testWidgets('divide by zero shows message', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byKey(const Key('first')), '5');
    await tester.enterText(find.byKey(const Key('second')), '0');
    await tester.tap(find.text('÷'));
    await tester.pump();

    expect(find.text('Cannot divide by zero'), findsOneWidget);
  });
}