class LengthConverter {
  static const units = ["См", "Метр", "Км"];

  static double convert(double value, String from, String to) {
    double meters;

    if (from == "См")
      meters = value / 100;
    else if (from == "Метр")
      meters = value;
    else
      meters = value * 1000;

    double result;
    if (to == "См")
      result = meters * 100;
    else if (to == "Метр")
      result = meters;
    else
      result = meters / 1000;

    return double.parse(result.toStringAsFixed(2));
  }
}
