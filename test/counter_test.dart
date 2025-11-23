import 'package:flutter_test/flutter_test.dart';
import 'package:guia_9_testeo/counter.dart';

void main() {
  group('Pruebas de la clase Counter', () {
    late Counter counter;

    setUp(() {
      counter = Counter();
    });

    test('El valor inicial debe ser 0', () {
      expect(counter.value, 0);
    });

    test('El valor debe incrementarse en 1', () {
      counter.increment();
      expect(counter.value, 1);
    });

    test('El valor debe decrementarse en 1', () {
      counter.increment(); // Primero incrementamos a 1
      counter.decrement();
      expect(counter.value, 0);
    });

    test('El valor debe resetearse a 0', () {
      counter.increment();
      counter.increment();
      counter.reset();
      expect(counter.value, 0);
    });

    test('Múltiples incrementos funcionan correctamente', () {
      counter.increment();
      counter.increment();
      counter.increment();
      expect(counter.value, 3);
    });
  });
}