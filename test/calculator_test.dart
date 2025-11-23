// Archivo: test/calculator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:guia_9_testeo/calculator.dart'; // ¡Verifica este nombre!

void main() {
  late Calculator calc;

  // setUp: Se ejecuta antes de cada test para reiniciar la calculadora
  setUp(() {
    calc = Calculator();
  });

  group('Pruebas de Calculadora', () {
    test('Suma dos números correctamente', () {
      expect(calc.add(2, 3), 5);
    });

    test('Resta dos números correctamente', () {
      expect(calc.subtract(5, 2), 3);
    });

    test('Multiplica dos números correctamente', () {
      expect(calc.multiply(4, 3), 12);
    });

    test('Divide dos números correctamente', () {
      expect(calc.divide(10, 2), 5.0);
    });

    test('Lanza error al dividir por cero', () {
      // Verificamos que lance la excepción esperada
      expect(() => calc.divide(5, 0), throwsArgumentError);
    });
  });
}
