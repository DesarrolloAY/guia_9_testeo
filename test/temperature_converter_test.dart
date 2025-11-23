import 'package:flutter_test/flutter_test.dart';
import 'package:guia_9_testeo/temperature_converter.dart'; // ¡Verifica el nombre del proyecto!

void main() {
  late TemperatureConverter converter;

  setUp(() {
    converter = TemperatureConverter();
  });

  group('Pruebas de Conversión de Temperatura', () {
    test('Debe convertir Celsius a Fahrenheit correctamente', () {
      // 0°C debe ser 32°F
      expect(converter.celsiusToFahrenheit(0), 32);
      // 100°C debe ser 212°F
      expect(converter.celsiusToFahrenheit(100), 212);
    });

    test('Debe convertir Fahrenheit a Celsius correctamente', () {
      // 32°F debe ser 0°C
      expect(converter.fahrenheitToCelsius(32), 0);
      // 212°F debe ser 100°C
      expect(converter.fahrenheitToCelsius(212), 100);
    });
  });
}
