import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Premium Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1F1F1F),
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFE2E2E2),
        hintColor: const Color(0xFF6B6B6B),
        fontFamily: 'Montserrat',
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  String _outputHistory = "";
  double _num1 = 0;
  String _operand = "";
  bool _clearOnNext = false;

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _outputHistory = "";
        _num1 = 0;
        _operand = "";
        _clearOnNext = false;
      } else if (buttonText == "⌫") {
        if (_output.length > 1) {
          _output = _output.substring(0, _output.length - 1);
        } else {
          _output = "0";
        }
      } else if (buttonText == "." && !_output.contains(".")) {
        _output += buttonText;
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "×" ||
          buttonText == "÷") {
        if (_operand.isNotEmpty && !_clearOnNext) {
          _calculateResult();
        }
        _num1 = double.parse(_output);
        _operand = buttonText;
        _outputHistory = _output + " " + _operand;
        _clearOnNext = true;
      } else if (buttonText == "x²") {
        _num1 = double.parse(_output);
        _outputHistory = "${_num1}²";
        _output = (_num1 * _num1).toString();
        _clearOnNext = true;
      } else if (buttonText == "√") {
        // FIX: Simplified and corrected square root logic
        _num1 = double.parse(_output);
        _outputHistory = "√${_num1}";
        if (_num1 >= 0) {
          _output = sqrt(_num1).toString();
        } else {
          _output = "Error"; // Handle square root of negative numbers
        }
        _clearOnNext = true;
      } else if (buttonText == "=") {
        if (_operand.isNotEmpty) {
          _calculateResult();
        }
        _operand = "";
        _outputHistory = "";
      } else {
        if (_clearOnNext) {
          _output = buttonText;
          _clearOnNext = false;
        } else {
          _output = _output == "0" ? buttonText : _output + buttonText;
        }
      }
    });
  }

  void _calculateResult() {
    double num2 = double.parse(_output);
    switch (_operand) {
      case "+":
        _output = (_num1 + num2).toString();
        break;
      case "-":
        _output = (_num1 - num2).toString();
        break;
      case "×":
        _output = (_num1 * num2).toString();
        break;
      case "÷":
        if (num2 != 0) {
          _output = (_num1 / num2).toString();
        } else {
          _output = "Error";
        }
        break;
    }
    // After calculation, ensure the result doesn't have an unnecessary trailing '.0'
    if (_output.endsWith(".0")) {
      _output = _output.substring(0, _output.length - 2);
    }
  }

  Widget _buildButton(
      String buttonText, Color color, Color textColor, double fontSize,
      {bool isFlex = false}) {
    return Expanded(
      flex: isFlex ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),
          onPressed: () => _onButtonPressed(buttonText),
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0, bottom: 20.0),
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _outputHistory,
                      style: TextStyle(
                        fontSize: 24.0,
                        color: Theme.of(context).hintColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _output,
                      style: TextStyle(
                        fontSize: 48.0,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const Divider(color: Color(0xFF3A3A3A), thickness: 1),
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Row(
                    children: <Widget>[
                      _buildButton(
                          "C", const Color(0xFF333333), Colors.white, 24.0),
                      _buildButton(
                          "⌫", const Color(0xFF333333), Colors.white, 24.0),
                      _buildButton("x²", const Color(0xFF333333), Colors.white,
                          24.0),
                      _buildButton(
                          "÷", const Color(0xFFE56A54), Colors.white, 24.0),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      _buildButton(
                          "7", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "8", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "9", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "×", const Color(0xFFE56A54), Colors.white, 24.0),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      _buildButton(
                          "4", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "5", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "6", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "-", const Color(0xFFE56A54), Colors.white, 24.0),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      _buildButton(
                          "1", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "2", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "3", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "+", const Color(0xFFE56A54), Colors.white, 24.0),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      _buildButton(
                          "√", const Color(0xFF333333), Colors.white, 24.0),
                      _buildButton(
                          "0", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          ".", const Color(0xFF2C2C2C), Colors.white, 24.0),
                      _buildButton(
                          "=", const Color(0xFFE56A54), Colors.white, 24.0),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}