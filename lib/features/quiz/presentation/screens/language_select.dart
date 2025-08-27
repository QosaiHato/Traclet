import 'package:flutter/material.dart';
import 'package:traclet/features/quiz/presentation/screens/topic_select.dart';
import 'package:traclet/features/quiz/presentation/widgets/cate_card.dart';

class LanguageSelect extends StatelessWidget {
  const LanguageSelect({super.key, required this.categories});

  final List<String> categories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(30),
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 2,
            children: categories
                .map((lang) => GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TopicSelect(language: lang),
                          ),
                        );
                      },
                      child: CateCard(title: lang),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}