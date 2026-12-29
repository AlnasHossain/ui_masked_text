import 'package:example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('switch shows and hides the values', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    expect(find.text('•••• •••• •••• 4444'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('4111 2222 3333 4444'), findsOneWidget);
  });
}
