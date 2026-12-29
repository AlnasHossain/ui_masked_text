import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_masked_text/ui_masked_text.dart';

Future<void> _expectMasked(
  WidgetTester tester,
  MaskedText widget,
  String expected,
) async {
  await tester.pumpWidget(
    Directionality(textDirection: TextDirection.ltr, child: widget),
  );
  expect(find.text(expected), findsOneWidget);
}

void main() {
  const cases = [
    (MaskType.name, 'Joe Smith', 'Joe S••••'),
    (MaskType.email, 'donjohn@gmail.com', 'do•••••@gmail.com'),
    (MaskType.phone, '+91 98765 43210', '••••••••3210'),
    (MaskType.creditCard, '4111 2222 3333 4444', '•••• •••• •••• 4444'),
    (MaskType.bankAccount, '123456789012', '••••••••9012'),
    (MaskType.ssn, '123456789', '•••-••-6789'),
    (MaskType.token, 'sk_live_998877665544', 'sk_l••••••••••••5544'),
  ];

  for (final (type, input, expected) in cases) {
    testWidgets('masks ${type.name}', (tester) async {
      await _expectMasked(tester, MaskedText(input, maskType: type), expected);
    });
  }

  const unexpected = [
    (MaskType.name, 'Jo'),
    (MaskType.email, 'donjohn.gmail.com'),
    (MaskType.email, 'don@john@gmail.com'),
    (MaskType.creditCard, '4111'),
    (MaskType.ssn, '12345678'),
    (MaskType.ssn, '123456789012'),
    (MaskType.token, 'sk_live'),
  ];

  for (final (type, input) in unexpected) {
    testWidgets('hides all of "$input" as ${type.name}', (tester) async {
      await _expectMasked(
        tester,
        MaskedText(input, maskType: type),
        '•' * input.length,
      );
    });
  }

  testWidgets('uses the given mask character and visible length',
      (tester) async {
    await _expectMasked(
      tester,
      const MaskedText(
        '9876543210',
        maskType: MaskType.phone,
        maskChar: 'X',
        visibleEndChars: 2,
      ),
      'XXXXXXXX10',
    );
  });

  testWidgets('custom type uses the given function', (tester) async {
    await _expectMasked(
      tester,
      MaskedText(
        'ABC-FIN-998822',
        maskType: MaskType.custom,
        customMasker: (text) => '${text.substring(0, 4)}XXXXXX',
      ),
      'ABC-XXXXXX',
    );
  });
}
