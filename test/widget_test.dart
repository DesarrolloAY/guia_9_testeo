import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guia_9_testeo/main.dart'; // Asegúrate que este import coincida con tu proyecto

void main() {
  testWidgets('Verifica que un botón aumente el contador', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);

    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));

    await tester.pump();

    expect(find.text('0'), findsNothing);

    expect(find.text('1'), findsOneWidget);
  });
}
