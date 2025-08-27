import 'package:flutter/material.dart';
import 'package:traclet/features/quiz/presentation/screens/topic_select.dart';

class CateCard extends StatelessWidget {
  const CateCard({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (context) {
      //         return TopicSelect();
      //       },
      //     ),
      //   );
      // },
      child: Container(
        width: 120, // optional, grid will scale anyway
        height: 120, // important: gives height to grid
        color: Colors.green,
        child: Center(child: Text(title, style: TextStyle(fontSize: 24))),
      ),
    );
  }
}
