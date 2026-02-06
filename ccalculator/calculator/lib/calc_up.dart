import 'package:flutter/material.dart';
import 'package:calculator/calculatorbutton.dart';

class Calc extends StatefulWidget {
  const Calc({super.key});

  @override
  State<Calc> createState() => _CalcState();
}

class _CalcState extends State<Calc> {
  String expression = "";
  String result = "0";

  // LEFT GRID BUTTONS

  final List<List<String>> leftButtons = [
    ["7", "8", "9"],
    ["4", "5", "6"],
    ["1", "2", "3"],
    ["C", "0", "+"],
  ];

  // RIGHT OPERATOR BUTTONS
  final List<String> operators = ["/", "*", "-", "="];

  void showSnack(String message, {Color color = const Color(0xFF89b4fa)}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: TextStyle(
              color: Color(0xFF1e1e2e),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          behavior: SnackBarBehavior.floating,
          // duration: Duration(seconds: 2),
          margin: EdgeInsets.fromLTRB(16, 16, 16, 16),
        ),
      );
  }

  void onButtonPress(String value) {
    setState(() {
      if (value == "C") {
        expression = "";
        result = "0";
        return;
      }

      if (value == "=") {
        if (expression.isEmpty || endsWithOperator(expression)) {
          result = "-";
          showSnack("Expression cannot end with an operator");
          return;
        }
        result = evaluateExpression(expression);

        if (result.toLowerCase() == "zero error") {
          showSnack("Cannot divide by zero");
          return;
        }

        return;
      }

      if (isOperator(value)) {
        if (expression.isEmpty) return;

        if (endsWithOperator(expression)) {
          expression = expression.substring(0, expression.length - 1) + value;
        } else {
          expression += value;
        }
        return;
      }

      // number pressed
      expression += value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF1e1e2e),
        centerTitle: true,
        title: Text(
          "Half-Calculator",
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFFcdd6f4),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // DISPLAY
            Expanded(
              child: Container(
                color: Color(0xFF1e1e2e),
                padding: EdgeInsets.all(16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Text(
                        expression,
                        style: TextStyle(
                          color: Color(0xFFcdd6f4),
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 8),
                    
                    Text(
                      result,
                      style: TextStyle(
                        color: Color(0xFFf38ba8),
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // BUTTONS
            Expanded(
              flex: 2,
              child: Container(
                color: Color(0xFF1e1e2e),
                padding: EdgeInsets.all(8),
                child: Row(
                  children: [
                    // NUMBERS & +
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          for (int i = 0; i < leftButtons.length; i++)
                            Expanded(
                              child: Row(
                                children: [
                                  for (
                                    int j = 0;
                                    j < leftButtons[i].length;
                                    j++
                                  )
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: 4,
                                          bottom: 4,
                                        ),
                                        child: CalculatorButton(
                                          text: leftButtons[i][j],
                                          onTap: () =>
                                              onButtonPress(leftButtons[i][j]),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(width: 4),

                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          for (int i = 0; i < operators.length; i++)
                            Expanded(
                              flex: i == operators.length - 1 ? 2 : 1,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 4),
                                child: CalculatorButton(
                                  text: operators[i],
                                  backgroundColor: const Color(0xFFf38ba8),
                                  textColor: const Color(0xFF1e1e2e),
                                  onTap: () => onButtonPress(operators[i]),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool isOperator(String x) {
    return x == "+" || x == "-" || x == "*" || x == "/";
  }

  bool endsWithOperator(String expr) {
    if (expr.isEmpty) return false;
    return isOperator(expr[expr.length - 1]);
  }

  bool isDigit(String ch) {
    return ch.codeUnitAt(0) >= 48 && ch.codeUnitAt(0) <= 57;
  }

  String evaluateExpression(String expr) {
    try {
      List<int> numbers = [];
      List<String> operators = [];

      int currentNumber = 0;

      for (int i = 0; i < expr.length; i++) {
        String ch = expr[i];

        if (isDigit(ch)) {
          currentNumber = currentNumber * 10 + int.parse(ch);
        } else {
          numbers.add(currentNumber);
          currentNumber = 0;
          operators.add(ch);
        }
      }

      numbers.add(currentNumber);

      // * and /
      for (int i = 0; i < operators.length; i++) {
        if (operators[i] == "*" || operators[i] == "/") {
          int a = numbers[i];
          int b = numbers[i + 1];

          if (operators[i] == "/" && b == 0) {
            return "Zero Error";
          }

          int res = operators[i] == "*" ? a * b : a ~/ b;

          numbers[i] = res;
          numbers.removeAt(i + 1);
          operators.removeAt(i);
          i--;
        }
      }

      // + and -
      int result = numbers[0];
      for (int i = 0; i < operators.length; i++) {
        result += operators[i] == "+" ? numbers[i + 1] : -numbers[i + 1];
      }

      return result.toString();
    } catch (_) {
      return "Error";
    }
  }
}
