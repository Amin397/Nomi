import 'package:bestie/Models/Question/create_answer_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/compose_new_question_services.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CreateQuestionController extends GetxController {
  late String categoryId;

  TextEditingController quizTitleTextController = TextEditingController();
  final ComposeNewQuestionServices _composeNewQuestion =
      ComposeNewQuestionServices();

  List<CreateAnswerModel> answersList = [
    CreateAnswerModel(id: 0, answerText: TextEditingController()),
  ];

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  initData() {
    categoryId = Get.arguments['categoryId'];
  }

  Future<void> addNewAnswer() async {
    if (answersList.length != 7) {
      answersList.add(
        CreateAnswerModel(
          id: answersList.length,
          answerText: TextEditingController(),
        ),
      );
    } else {
      showErrorSnackBar(body: 'You can define up to 6 options.');
    }

    update(['addItem']);
  }

  void deleteItem({required CreateAnswerModel answer}) {
    answersList.remove(answer);
    update(['addItem']);
  }

  Future<void> createQuestion() async {
    if (answersList.length == 7) {
      showLoadingAlert();
      ApiResult? result = await _composeNewQuestion.composeNewQuestion(
        categoryId: categoryId,
        title: quizTitleTextController.text,
        options: answersList.where((s)=>s.id != 0).toList().map((e) => e.answerText.text).toList(),
      );
      Get.back();

      if (result is ApiResult && result.statusCode == 201) {
        Get.back(result: true);
        showSuccessSnackBar(body: 'New Question was created successfully');
      } else {
        showErrorSnackBar();
      }
    } else {
      showErrorSnackBar(body: 'You must define at least 2 options.');
    }
  }
}
