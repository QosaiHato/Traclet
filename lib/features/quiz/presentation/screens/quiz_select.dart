import 'package:flutter/material.dart';
import 'package:traclet/features/quiz/data/datasources/data.dart';
import 'package:traclet/features/quiz/presentation/screens/quiz.dart';

class QuizSelect extends StatelessWidget {
  const QuizSelect({super.key, required this.language, required this.topic});

  final String language;
  final String topic;

  @override
  Widget build(BuildContext context) {
    final quizList = quizzes[language]?[topic] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('$topic Quizzes'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: quizList.length,
        itemBuilder: (context, index) {
          final quiz = quizList[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(quiz.name),
              subtitle: Text('${quiz.questions.length} questions'),
              onTap: () {
              
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => QuizScreen(quiz: quiz),
    ),
  );

              },
            ),
          );
        },
      ),
    );
  }
}