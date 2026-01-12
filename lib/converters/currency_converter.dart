class CurrencyConverter {
  static const units = ["RUB", "USD", "EUR"];

  static const rates = {"RUB": 1.0, "USD": 78.23, "EUR": 92.09};

  static double convert(double value, String from, String to) {
    double rub = value * rates[from]!;
    var finalRub = rub / rates[to]!;
    return double.parse(finalRub.toStringAsFixed(2));
  }
}
