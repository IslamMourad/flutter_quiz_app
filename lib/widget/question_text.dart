import 'package:flutter/material.dart';

class QuestionText extends StatelessWidget {
  final String text; // متغير يستقبل النص الممرر له من الخارج

  const QuestionText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text, // نعرض هنا المتغير الداخلي للويدجت
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}