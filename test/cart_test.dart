import 'package:flutter_test/flutter_test.dart';
import 'package:guia_9_testeo/cart.dart';

void main() {
  late Cart cart;

  // Inicializamos el carrito vacío antes de cada prueba
  setUp(() {
    cart = Cart();
  });

  group('Pruebas de Carrito de Compras (Cart)', () {
    test('El carrito debe iniciar vacío', () {
      expect(cart.getItemCount(), 0);
    });

    test('Debe permitir agregar productos y actualizar el conteo', () {
      cart.addProduct('Laptop');
      cart.addProduct('Mouse');

      // Esperamos tener 2 productos
      expect(cart.getItemCount(), 2);
    });

    test('Debe permitir eliminar productos existentes', () {
      // Arrange: Agregamos primero
      cart.addProduct('Teclado');
      cart.addProduct('Monitor');

      // Act: Eliminamos uno
      cart.removeProduct('Teclado');

      // Assert: Debería quedar solo 1 (el Monitor)
      expect(cart.getItemCount(), 1);
    });

    test('No debe fallar ni reducir cuenta al eliminar algo que no existe', () {
      cart.addProduct('Audífonos');

      // Intentamos borrar algo que no está
      cart.removeProduct('Cámara Web');

      // El conteo debe seguir siendo 1
      expect(cart.getItemCount(), 1);
    });
  });
}
