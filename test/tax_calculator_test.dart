import 'package:flutter_test/flutter_test.dart';

import 'package:guia_9_testeo/tax_calculator.dart';

void main() {
  late TaxCalculator taxCalc;

  setUp(() {
    taxCalc = TaxCalculator();
  });

  group('Pruebas de TaxCalculator (IGV)', () {
    test('Debe calcular el 18% correctamente para una lista de precios', () {
      // Datos de prueba según la guía
      final prices = [100.0, 250.0, 50.0];
      // Suma total = 400.
      // El 18% de 400 es 72.

      final igv = taxCalc.calculateIGV(prices);

      expect(igv, 72.0);
    });

    test('Debe devolver 0 si la lista de precios está vacía', () {
      final prices = <double>[];

      final igv = taxCalc.calculateIGV(prices);

      expect(igv, 0.0);
    });

    test('Debe manejar decimales correctamente', () {
      // Ejemplo: 10.50 + 20.50 = 31.00
      // 18% de 31 = 5.58
      final prices = [10.50, 20.50];

      final igv = taxCalc.calculateIGV(prices);

      // Usamos 'closeTo' para manejar imprecisiones de punto flotante si fuera necesario,
      // pero para este caso simple exactitud suele funcionar.
      expect(igv, 5.58);
    });
  });
}
