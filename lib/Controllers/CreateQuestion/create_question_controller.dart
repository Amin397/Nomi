import 'package:bestie/Models/Question/create_answer_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CreateQuestionController extends GetxController {
  RxInt radioGroupValue = 0.obs;


  TextEditingController quizTitleTextController = TextEditingController();

  List<CreateAnswerModel> answersList = [
    CreateAnswerModel(id: 0, answerText: TextEditingController()),
  ];

  Future<void> addNewAnswer() async {
    radioGroupValue(answersList.length + 1);
    answersList.add(
      CreateAnswerModel(
        id: answersList.length + 1,
        answerText: TextEditingController(),
      ),
    );

    update(['addItem']);
  }

  void deleteItem({required CreateAnswerModel answer}) {
    answersList.remove(answer);
    update(['addItem']);
  }
}
