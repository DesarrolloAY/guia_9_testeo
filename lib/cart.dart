class Cart {
  // Lista privada para almacenar los productos
  final List<String> _products = [];

  // Método para añadir un producto
  void addProduct(String product) {
    _products.add(product);
  }

  // Método para remover un producto
  void removeProduct(String product) {
    // Verificamos si existe antes de intentar borrarlo (buena práctica)
    if (_products.contains(product)) {
      _products.remove(product);
    }
  }

  // Método para obtener el conteo total
  int getItemCount() {
    return _products.length;
  }
}
