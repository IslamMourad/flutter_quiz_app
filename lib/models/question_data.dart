import 'package:my_quiz_v1/models/question_model.dart';

List<QuestionModel> questionList = [
  QuestionModel(
    questionText: 'جهد الكهرباء فى مصر للمنازل كم فولت؟',
    options: ['220 V', '380 V', '400 V', '660 V'],
    correctAnswerIndex: 0, // الإجابة الأولى هي الصحيحة
  ),
  QuestionModel(
    questionText: 'ما هي وحدة قياس التردد الكهربائي؟',
    options: ['أمبير', 'هرتز', 'واط', 'أوم'],
    correctAnswerIndex: 1, // الإجابة الثانية هي الصحيحة
  ),
  QuestionModel(
    questionText:
        'ما هو العنصر المسؤول عن حماية الدائرة من التيار الزائد؟',
    options: [
      'المكثف',
      'المقاومة',
      'الفيوز (المنصهر)',
      'الدايود',
    ],
    correctAnswerIndex: 2, // الإجابة الثالثة هي الصحيحة
  ),
  QuestionModel(
    questionText:
        'ما هي وظيفة الأوفرلود (Overload Relay) في دوائر التحكم؟',
    options: [
      'تغيير اتجاه دوران المحرك',
      'حماية المحرك من ارتفاع التيار الزائد',
      'تحويل التيار المتردد إلى مستمر',
      'خفض جهد التغذية',
    ],
    correctAnswerIndex:
        1, // الإجابة الصحيحة هي الخيار الثاني: حماية المحرك
  ),
  QuestionModel(
    questionText:
        'أي من العناصر التالية يُستخدم لضبط زمن تأخير التشغيل أو الفصل؟',
    options: [
      'الكونتاكتور (Contactor)',
      'الفيوز (Fuse)',
      'التايمر (Timer)',
    ],
    correctAnswerIndex:
        2, // الإجابة الصحيحة هي الخيار الثالث: التايمر
  ),
];
