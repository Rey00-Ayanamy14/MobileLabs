class AreaConverter {
  static const units = ["Кв. м", "Га", "Кв. км"];

  static double convert(double value, String from, String to) {
    double m2;

    if (from == "Кв. м")
      m2 = value;
    else if (from == "Га")
      m2 = value * 10000;
    else
      m2 = value * 1_000_000;

    double result;
    if (to == "Кв. м")
      result = m2;
    else if (to == "Га")
      result = m2 / 10000;
    else
      result = m2 / 1_000_000;

    return double.parse(result.toStringAsFixed(2));
  }
}
