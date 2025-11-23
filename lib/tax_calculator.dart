class TaxCalculator {
  // Calcula el 18% (IGV) del total de la lista de precios
  double calculateIGV(List<double> prices) {
    double total = 0;

    // Sumamos cada precio de la lista
    for (var price in prices) {
      total += price;
    }

    // Retornamos el 18% del total
    return total * 0.18;
  }
}
