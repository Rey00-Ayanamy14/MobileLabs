class WeightConverter {
  static const units = ["Грамм", "Кг", "Тонна"];

  static double convert(double value, String from, String to) {
    double grams;

    if (from == "Грамм")
      grams = value;
    else if (from == "Кг")
      grams = value * 1000;
    else
      grams = value * 1000000;

    double result;
    if (to == "Грамм")
      result = grams;
    else if (to == "Кг")
      result = grams / 1000;
    else
      result = grams / 1000000;

    return double.parse(result.toStringAsFixed(2));
  }
}
