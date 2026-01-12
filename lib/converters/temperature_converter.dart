class TemperatureConverter {
  static const units = ["C", "F", "K"];

  static double convert(double value, String from, String to) {
    double c;

    if (from == "C")
      c = value;
    else if (from == "F")
      c = (value - 32) * 5 / 9;
    else
      c = value - 273.15;

    double result;
    if (to == "C")
      result = c;
    else if (to == "F")
      result = c * 9 / 5 + 32;
    else
      result = c + 273.15;

    return double.parse(result.toStringAsFixed(2));
  }
}
