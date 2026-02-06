import 'package:flutter/material.dart';

class BMICategory {
  final String label;
  final Color color;

  const BMICategory(this.label, this.color);
}

double calculateBMI(int height, int weight) {
  double heightInMeters = height / 100.0;
  double bmi = weight / (heightInMeters * heightInMeters);
  return bmi;
}

BMICategory getBMICategory(double bmi) {
  if (bmi < 18.5) {
    return BMICategory('Underweight', Colors.blue);
  } else if (bmi < 25) {
    return BMICategory('Optimum Range', Colors.green);
  } else if (bmi < 30) {
    return BMICategory('Overweight', Colors.orange);
  } else if (bmi < 35) {
    return BMICategory('Class I Obesity', Colors.deepOrange);
  } else if (bmi < 40) {
    return BMICategory('Class II Obesity', Colors.red);
  } else {
    return BMICategory('Class III Obesity', Colors.red.shade900);
  }
}

String getBMIFeedbackMessage(double bmi) {
  if (bmi < 18.5) {
    return 'Your body weight is below the healthy range. Focusing on a balanced, nutrient-dense diet may help improve strength, energy, and overall well-being.';
  } else if (bmi >= 18.5 && bmi < 25) {
    return 'Great news! Your body weight falls within the healthy range. Maintaining your current lifestyle with balanced nutrition and regular activity is encouraged.';
  } else if (bmi >= 25 && bmi < 30) {
    return 'Your body weight is slightly above the recommended range. Small, consistent lifestyle changes—such as increased physical activity and mindful eating—can make a positive difference.';
  } else if (bmi >= 30 && bmi < 35) {
    return 'This falls under Class I obesity. Gradual weight management through healthy habits and professional guidance can significantly improve overall health.';
  } else if (bmi >= 35 && bmi < 40) {
    return 'This falls under Class II obesity. Seeking support from a healthcare professional can help you manage potential health risks effectively and safely.';
  } else {
    return 'This falls under Class III obesity. Professional medical guidance is strongly advised to develop a personalized plan for long-term health and well-being.';
  }
}
