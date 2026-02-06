import 'package:flutter/material.dart';

class Calc extends StatefulWidget {
  const Calc({super.key});

  @override
  State<Calc> createState() => _CalcState();
}

class _CalcState extends State<Calc> {
  String expression = "";
  String result = "0";

  // LEFT GRID BUTTONS
  final List<String> leftButtons = [
    "7",
    "8",
    "9",
    "4",
    "5",
    "6",
    "1",
    "2",
    "3",
    "C",
    "0",
    "+",
  ];

  // RIGHT OPERATOR BUTTONS
  final List<String> operators = ["/", "*", "-", "="];

  void onButtonPress(String value) {
    setState(() {
      if (value == "C") {
        expression = "";
        result = "0";
        return;
      }

      if (value == "=") {
        if (expression.isEmpty || endsWithOperator(expression)) return;
        result = evaluateExpression(expression);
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
            fontSize: 20,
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
                    Text(
                      expression,
                      style: TextStyle(color: Color(0xFFcdd6f4), fontSize: 24),
                    ),
                    SizedBox(height: 8),
                    Text(
                      result,
                      style: TextStyle(
                        color: Color(0xFFf38ba8),
                        fontSize: 40,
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
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: leftButtons.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.1,
                        ),
                        itemBuilder: (context, index) {
                          return calculatorButton(leftButtons[index]);
                        },
                      ),
                    ),

                    SizedBox(width: 8),

                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          for (int i = 0; i < operators.length; i++)
                            Expanded(
                              flex: i == operators.length - 1 ? 2 : 1,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: calculatorButton(
                                  operators[i],
                                  color: Color(0xFFf38ba8),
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

  Widget calculatorButton(String text, {Color? color, double fontSize = 24}) {
    return GestureDetector(
      onTap: () => onButtonPress(text),
      child: Container(
        decoration: BoxDecoration(
          color: color ?? Color(0xFF11111b),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: Color(0xFFcdd6f4),
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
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
          return "Error";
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
