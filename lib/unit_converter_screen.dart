import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'main.dart';
import 'converters/length_converter.dart';
import 'converters/temperature_converter.dart';
import 'converters/weight_converter.dart';
import 'converters/area_converter.dart';
import 'converters/currency_converter.dart';

class UnitConverterScreen extends StatefulWidget {
  final String type;
  const UnitConverterScreen({super.key, required this.type});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  List<String> units = [];
  String from = "";
  String to = "";
  String input = "";
  String result = "0";

  @override
  void initState() {
    super.initState();
    _initUnits();
  }

  void _initUnits() {
    if (widget.type == "ДЛИНА")
      units = LengthConverter.units;
    else if (widget.type == "ТЕМПЕРАТУРА")
      units = TemperatureConverter.units;
    else if (widget.type == "ВЕС")
      units = WeightConverter.units;
    else if (widget.type == "ПЛОЩАДЬ")
      units = AreaConverter.units;
    else
      units = CurrencyConverter.units;

    from = units.first;
    to = units[1];
  }

  void _convert() {
    if (input.isEmpty) {
      setState(() => result = "0");
      return;
    }

    try {
      Parser p = Parser();
      Expression exp = p.parse(
        input.endsWith("+") ||
                input.endsWith("-") ||
                input.endsWith("*") ||
                input.endsWith("/")
            ? input.substring(0, input.length - 1)
            : input,
      );
      double val = exp.evaluate(EvaluationType.REAL, ContextModel());

      double res;
      if (widget.type == "ДЛИНА")
        res = LengthConverter.convert(val, from, to);
      else if (widget.type == "ТЕМПЕРАТУРА")
        res = TemperatureConverter.convert(val, from, to);
      else if (widget.type == "ВЕС")
        res = WeightConverter.convert(val, from, to);
      else if (widget.type == "ПЛОЩАДЬ")
        res = AreaConverter.convert(val, from, to);
      else
        res = CurrencyConverter.convert(val, from, to);

      setState(
        () => result = res % 1 == 0 ? res.toInt().toString() : res.toString(),
      );
    } catch (e) {
      setState(() => result = "Error");
    }
  }

  void _onKey(String key) {
    setState(() {
      if (key == "C") {
        input = "";
        result = "0";
      } else if (key == "DEL") {
        if (input.isNotEmpty) input = input.substring(0, input.length - 1);
      } else if (key == ".") {
        if (input.isEmpty)
          input = "0.";
        else if (!input.split(RegExp(r'[+\-*/]')).last.contains("."))
          input += ".";
      } else if ("+-*/".contains(key)) {
        if (input.isNotEmpty && !"+-*/".contains(input[input.length - 1]))
          input += key;
      } else {
        if (input == "0")
          input = key;
        else
          input += key;
      }
      _convert();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(widget.type),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_vert, color: AppColors.accent),
            onPressed: () {
              setState(() {
                final temp = from;
                from = to;
                to = temp;
              });
              _convert();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildUnitSelector(),
          _buildDisplay(),
          const Spacer(),
          _buildKeyboard(),
        ],
      ),
    );
  }

  Widget _buildUnitSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _customDropdown(
            from,
            (v) => setState(() {
              from = v!;
              _convert();
            }),
          ),
          const Icon(Icons.arrow_forward, color: AppColors.secondaryText),
          _customDropdown(
            to,
            (v) => setState(() {
              to = v!;
              _convert();
            }),
          ),
        ],
      ),
    );
  }

  Widget _customDropdown(String value, Function(String?) onChanged) {
    return DropdownButton<String>(
      value: value,
      dropdownColor: AppColors.displayBg,
      style: const TextStyle(color: AppColors.accent, fontFamily: 'Courier'),
      underline: Container(height: 1, color: AppColors.secondaryText),
      items: units
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildDisplay() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.displayBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondaryText.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            input.isEmpty ? "0" : input,
            style: const TextStyle(
              fontSize: 20,
              color: AppColors.secondaryText,
            ),
          ),
          const Divider(color: AppColors.secondaryText, height: 20),
          Text(
            result,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboard() {
    final keys = [
      "1",
      "2",
      "3",
      "+",
      "4",
      "5",
      "6",
      "-",
      "7",
      "8",
      "9",
      "*",
      "0",
      ".",
      "C",
      "DEL",
    ];
    return Container(
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.4,
        ),
        itemCount: keys.length,
        itemBuilder: (context, i) => _calcButton(keys[i]),
      ),
    );
  }

  Widget _calcButton(String text) {
    bool isAction = text == "C" || text == "DEL";
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _onKey(text),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: isAction ? AppColors.btnFunction : AppColors.btnNormal,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
