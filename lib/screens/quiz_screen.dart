import 'package:flutter/material.dart';
import 'package:my_quiz_v1/models/question_data.dart';
import 'package:my_quiz_v1/widget/answers.dart';
import 'package:my_quiz_v1/screens/result_screen.dart'; // النتيجه
import 'package:my_quiz_v1/widget/question_text.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  String? selectedOption;
  int score =
      0; // متغير حفظ الدرجة الناتجة عن الإجابات الصحيحة

  @override
  Widget build(BuildContext context) {
    final currentQuestion =
        questionList[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('إختبار كهرباء بسيط'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child:SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'الاسئلة ${currentQuestionIndex + 1} من ${questionList.length}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
              // نص السؤال
              QuestionText(
                text: currentQuestion.questionText,
              ),
              const SizedBox(height: 20),

              // توليد أزرار الإجابات مع فحص الألوان (المنطق الأصلي محفوظ بالكامل)
              ...currentQuestion.options.map((option) {
                Color buttonColor = Colors.grey;

                if (selectedOption != null) {
                  final correctAnswerText =
                      currentQuestion
                          .options[currentQuestion
                          .correctAnswerIndex];

                  if (option == correctAnswerText) {
                    buttonColor = Colors
                        .green; // إظهار الصحيحة بالأخضر
                  } else if (option == selectedOption) {
                    buttonColor = Colors
                        .red; // إظهار اختيار المستخدم الخاطئ بالأحمر
                  }
                }

                return Answers(
                  optionText: option,
                  backgroundColor: buttonColor,
                  onTap: () {
                    // السماح بالاختيار مرة واحدة فقط لكل سؤال
                    if (selectedOption == null) {
                      setState(() {
                        selectedOption = option;

                        // زيادة النتيجة إذا كانت الإجابة المختارة صحيحة
                        final correctAnswerText =
                            currentQuestion
                                .options[currentQuestion
                                .correctAnswerIndex];
                        if (option == correctAnswerText) {
                          score++;
                        }
                      });
                    }
                  },
                );
              }),

              const SizedBox(height: 100),

              // زر التبديل: في السؤال الأخير يصبح Finish وينتقل لصفحة النتيجة
              currentQuestionIndex ==
                      questionList.length - 1
                  ? ElevatedButton(
                      style:  ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: () {
                        // الانتقال لشاشة النتيجة مع تمرير الدرجة وإجمالي الأسئلة
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ResultScreen(
                                  score: score,
                                  totalQuestions:
                                      questionList.length,
                                ),
                          ),
                        );
                      },
                      child: const Text(
                        "النتيجة",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                      ),
                      onPressed: selectedOption == null
                          ? null
                          : () {
                              setState(() {
                                currentQuestionIndex++;
                                selectedOption =
                                    null; // تصفير الاختيار للانتقال للسؤال التالي
                              });
                            },
                      child: const Text(
                        "التالي",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
