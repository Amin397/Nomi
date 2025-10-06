import 'package:get/get.dart';

class QuestionModel {
  int id;
  String title;
  RxBool isExpanded;
  List<AnswerModel> answers;

  QuestionModel({
    required this.id,
    required this.title,
    required this.isExpanded,
    required this.answers,
  });
}

class AnswerModel {
  int id;
  String title;
  RxBool isCorrect;

  AnswerModel({required this.id, required this.title, required this.isCorrect});
}
