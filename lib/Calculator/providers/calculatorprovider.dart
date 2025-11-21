import 'package:flutter/foundation.dart';
import 'package:math_expressions/math_expressions.dart';

class Calculatorprovider extends ChangeNotifier {
  String input = "0";
  String result = "0";

  bool _isOperator(String c) => "+-*/".contains(c);

  /// Add numbers
  void addDigital(String digit) {
    input += digit;
    notifyListeners();
  }

  /// Add operators (+ - × ÷ %)
  void addOperator(String operator) {
    if (input.isEmpty) return;

    String last = input[input.length - 1];

    // Normalize custom symbols
    if (operator == "×") operator = "*";
    if (operator == "÷") operator = "/";

    // prevent double operators
    if (_isOperator(last)) return;

    input += operator;
    notifyListeners();
  }

  /// Decimal
  void addDecimal() {
    // avoid .. or multiple decimals in the same number
    String lastNumber = input.split(RegExp(r'[+\-*/]')).last;
    if (lastNumber.contains(".")) return;

    input += ".";
    notifyListeners();
  }

  /// Backspace
  void removeLast() {
    if (input.isEmpty) return;
    input = input.substring(0, input.length - 1);
    notifyListeners();
  }

  /// Clear all
  void clear() {
    input = "";
    result = "";
    notifyListeners();
  }

  /// Calculate
  void calculate() {
    if (input.isEmpty) return;

    try {
      String expString = input;

      expString = expString.replaceAll("×", "*").replaceAll("÷", "/");

      Parser p = Parser();
      Expression exp = p.parse(expString);
      ContextModel cm = ContextModel();

      double eval = exp.evaluate(EvaluationType.REAL, cm);

      result = eval.toString();
    } catch (e) {
      result = "Error";
    }
    notifyListeners();
  }
}
