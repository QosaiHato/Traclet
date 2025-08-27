import 'package:flutter/material.dart';
import 'package:traclet/features/quiz/presentation/screens/language_select.dart';

void main() {
  runApp(const Tracelet());
}

class Tracelet extends StatelessWidget {
  const Tracelet({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ["Java", "PHP", "C++", "Python"];
    return MaterialApp(home: LanguageSelect(categories: categories));
  }
}
