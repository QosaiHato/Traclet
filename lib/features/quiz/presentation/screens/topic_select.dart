import 'package:flutter/material.dart';

import 'package:traclet/features/quiz/data/datasources/data.dart';
import 'package:traclet/features/quiz/presentation/screens/quiz_select.dart';

class TopicSelect extends StatelessWidget {
  const TopicSelect({super.key, required this.language});

  final String language;

  @override
  Widget build(BuildContext context) {
    final topics = quizzes[language]?.keys.toList() ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('$language Topics'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(topic),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizSelect(
                      language: language,
                      topic: topic,
                    ),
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