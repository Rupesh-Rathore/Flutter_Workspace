import 'package:flutter/material.dart';
import 'result_screen.dart';
import 'bmi_calculation.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String gender = '';
  int height = 170;
  int weight = 75;
  int age = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 10, right: 10, left: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  genderCard(
                    genderLabel: 'MALE',
                    icon: Icons.male,
                    isSelected: gender == 'male',
                  ),
                  genderCard(
                    genderLabel: 'FEMALE',
                    icon: Icons.female,
                    isSelected: gender == 'female',
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 10, right: 10, left: 10),
              child: Card(
                color: Color(0xFF0A2A4F),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "HEIGHT",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          height.toString(),
                          style: TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'cm',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: height.toDouble(),
                      min: 120,
                      max: 215,
                      activeColor: Color(0xFF36ECDE),
                      inactiveColor: Color(0xFF00203f),
                      onChanged: (double newvalue) {
                        setState(() {
                          height = newvalue.round();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 10, right: 10, left: 10),
              child: Row(
                children: [
                  valueCard(
                    valueLabel: 'WEIGHT',
                    value: weight,
                    decrementTag: 'weight-decrement',
                    incrementTag: 'weight-increment',
                    decrement: () {
                      setState(() {
                        if (weight > 1) {
                          weight--;
                        }
                      });
                    },
                    increment: () {
                      setState(() {
                        weight++;
                      });
                    },
                  ),
                  valueCard(
                    valueLabel: 'AGE',
                    value: age,
                    decrementTag: 'age-decrement',
                    incrementTag: 'age-increment',
                    decrement: () {
                      setState(() {
                        if (age > 1) {
                          age--;
                        }
                      });
                    },
                    increment: () {
                      setState(() {
                        age++;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (gender.toLowerCase().trim().length != 0) {
                double bmi = calculateBMI(height, weight);
                BMICategory category = getBMICategory(bmi);
                String message = getBMIFeedbackMessage(bmi);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(
                      bmi: bmi,
                      category: category,
                      message: message,
                      gender: gender,
                      height: height,
                      weight: weight,
                      age: age,
                    ),
                  ),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF36ECDE),
                    Color(0xFF00A6C8), // Teal anchor (lighter than bg)
                  ],
                ),
              ),
              margin: EdgeInsets.only(top: 10),
              width: double.infinity,
              height: 65,
              child: Center(
                child: Text(
                  'CALCULATE',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF00203f),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget genderCard({
    required String genderLabel,
    required IconData icon,
    required bool isSelected,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            gender = genderLabel.toLowerCase();
          });
        },
        child: Card(
          elevation: 4,
          // margin: EdgeInsets.all(15),
          color: Color(0xFF0A2A4F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 80,
                color: isSelected ? Color(0xFF36ECDE) : Color(0xFFE6E9EC),
              ),
              SizedBox(height: 15),
              Text(
                genderLabel,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Color(0xFF36ECDE) : Color(0xFFE6E9EC),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget valueCard({
    required String valueLabel,
    required int value,
    required String decrementTag,
    required String incrementTag,
    required VoidCallback decrement,
    required VoidCallback increment,
  }) {
    return Expanded(
      child: Card(
        elevation: 4,
        // margin: EdgeInsets.all(15),
        color: Color(0xFF0A2A4F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              valueLabel,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              value.toString(),
              style: TextStyle(fontSize: 45, fontWeight: FontWeight.w900),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                changeButton(
                  heroTag: decrementTag,
                  icon: Icons.remove,
                  onPressed: decrement,
                ),
                SizedBox(width: 10),
                changeButton(
                  heroTag: incrementTag,
                  icon: Icons.add,
                  onPressed: increment,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget changeButton({
    required String heroTag,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return FloatingActionButton(
      onPressed: onPressed,
      heroTag: heroTag,
      backgroundColor: Colors.transparent,
      child: Container(
        width: 56,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF36ECDE), // Aqua
              Color(0xFF1BBFB4), // Teal (lighter than bg)
            ],
          ),
        ),
        child: Icon(
          icon,
          color: Color(0xFF0A2A4F),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

}
