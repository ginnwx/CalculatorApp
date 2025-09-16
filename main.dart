import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = "0";
  String firstNum = "";
  String secondNum = "";
  String operator = "";
  bool shouldClear = false;

  final List<String> buttons = [
    "1", "2", "3", "/",
    "4", "5", "6", "*",
    "7", "8", "9", "-",
    "0", ".", "=", "+",
    "C"
  ];

  void _onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        // очистка
        display = "0";
        firstNum = "";
        secondNum = "";
        operator = "";
      } else if (value == "+" || value == "-" || value == "*" || value == "/") {
        // выбор операции
        firstNum = display;
        operator = value;
        shouldClear = true;
      } else if (value == "=") {
        // вычисление
        secondNum = display;
        double num1 = double.tryParse(firstNum) ?? 0;
        double num2 = double.tryParse(secondNum) ?? 0;
        double result = 0;

        if (operator == "+") {
          result = num1 + num2;
        } else if (operator == "-") {
          result = num1 - num2;
        } else if (operator == "*") {
          result = num1 * num2;
        } else if (operator == "/") {
          if (num2 == 0) {
            display = "Ошибка";
            return;
          } else {
            result = num1 / num2;
          }
        }
        display = result.toString();
        operator = "";
        firstNum = "";
        secondNum = "";
      } else if (value == ".") {
        // десятичная точка
        if (!display.contains(".")) {
          display += ".";
        }
      } else {
        // цифры
        if (display == "0" || shouldClear) {
          display = value;
          shouldClear = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget _buildButton(String text) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[850],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => _onButtonPressed(text),
        child: Text(
          text,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // дисплей
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                display,
                style: const TextStyle(color: Colors.white, fontSize: 48),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          // кнопки
          Expanded(
            flex: 5,
            child: GridView.builder(
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 колонки
              ),
              itemBuilder: (context, index) {
                return _buildButton(buttons[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
