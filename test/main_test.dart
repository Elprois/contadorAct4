import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:number_comparator/main.dart';

void main() {
  testWidgets('Number comparison UI test', (WidgetTester tester) async {
    // Construye la app y dispara un frame.
    await tester.pumpWidget(const MyApp());

    // Encuentra los TextFields y el botón.
    final Finder num1Field = find.widgetWithText(TextField, 'Primer número');
    final Finder num2Field = find.widgetWithText(TextField, 'Segundo número');
    final Finder compareButton = find.widgetWithText(ElevatedButton, 'Comparar');

    // Verifica que los widgets iniciales están presentes.
    expect(num1Field, findsOneWidget);
    expect(num2Field, findsOneWidget);
    expect(compareButton, findsOneWidget);

    // Caso 1: num1 > num2
    await tester.enterText(num1Field, '10');
    await tester.enterText(num2Field, '5');
    await tester.tap(compareButton);
    await tester.pump();
    expect(find.text('El número 10 es mayor que el número 5.'), findsOneWidget);

    // Caso 2: num1 < num2
    await tester.enterText(num1Field, '3');
    await tester.enterText(num2Field, '8');
    await tester.tap(compareButton);
    await tester.pump();
    expect(find.text('El número 3 es menor que el número 8.'), findsOneWidget);

    // Caso 3: num1 = num2
    await tester.enterText(num1Field, '7');
    await tester.enterText(num2Field, '7');
    await tester.tap(compareButton);
    await tester.pump();
    expect(find.text('Ambos números son iguales.'), findsOneWidget);

    // Caso 4: Input inválido
    await tester.enterText(num1Field, 'abc');
    await tester.enterText(num2Field, '7');
    await tester.tap(compareButton);
    await tester.pump();
    expect(find.text('Por favor, ingresa dos números válidos.'), findsOneWidget);
  });
}
