import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playcrypto365/main.dart';

void main() {
  testWidgets('App launches without error', (WidgetTester tester) async {
    await tester.pumpWidget(const PlayCrypto365App());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
