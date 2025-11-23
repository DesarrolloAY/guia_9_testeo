// Archivo: lib/calculator.dart
class Calculator {
  int add(int a, int b) => a + b;

  // Corregido: en el PDF aparecía "ab"
  int subtract(int a, int b) => a - b;

  int multiply(int a, int b) => a * b;

  double divide(int a, int b) {
    // Corregido: en el PDF aparecía "b=0" (asignación) en vez de "b==0" (comparación)
    if (b == 0) throw ArgumentError("Division by zero");
    return a / b;
  }
}
