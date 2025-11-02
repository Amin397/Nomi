import 'dart:math';

import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Answers/correct_answers_model.dart';
import 'package:bestie/Models/Category/category_model.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/Question/question_model.dart';
import 'package:bestie/Models/Question/quiz_links_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:get/get.dart';

class SingleCategoryController extends GetxController {
  final ComposeService _composeService;

  SingleCategoryController(this._composeService);

  RxBool isLoaded = false.obs;

  late CategoryModel category;
  List<CategoryQuestionsModel> questionList = [];
  List<CorrectAnswersModel> correctAnswers = [];

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  initData() {
    getSingleCategory();
  }

  Future<void> getSingleCategory() async {
    category = Get.arguments['cat'];

    getQuestions();
  }

  Future<void> getQuestions() async {
    ApiResult? result = await _composeService.getQuestions(
      catId: category.id.toString(),
    );
    if (result is ApiResult && result.statusCode == 200) {
      questionList = CategoryQuestionsModel.listFromJson(result.body);
      for (var o in questionList) {
        if (Blocs.sessionBloc.sessionQuiz.any((e) => e.id == o.id)) {
          o.isAdded(true);
        }
      }

      ApiResult? result2 = await _composeService.getCorrectAnswers();
      if (result2 is ApiResult && result2.statusCode == 200) {
        correctAnswers = CorrectAnswersModel.listFromJson(result2.body);

        for (var o in questionList) {
          if (correctAnswers.any((e) => e.questionId == o.id)) {
            o.options!
                .singleWhere(
                  (e) =>
                      e.option ==
                      correctAnswers
                          .singleWhere((e) => e.questionId == o.id)
                          .selectedOption,
                )
                .isCorrect(true);
          }
        }
      }
      isLoaded(true);
    }
  }

  //
  // List<QuestionModel> questionList = [
  //   QuestionModel(
  //     id: 0,
  //     title: 'What is my favorite color?',
  //     isExpanded: false.obs,
  //     answers: [
  //       AnswerModel(id: 0, title: 'Red', isCorrect: false.obs),
  //       AnswerModel(id: 1, title: 'Blue', isCorrect: true.obs),
  //       AnswerModel(id: 2, title: 'Green', isCorrect: false.obs),
  //       AnswerModel(id: 3, title: 'Yellow', isCorrect: false.obs),
  //     ],
  //   ),
  //   QuestionModel(
  //     id: 1,
  //     title: 'What is my favorite football team?',
  //     isExpanded: false.obs,
  //     answers: [
  //       AnswerModel(id: 0, title: 'Barcelona', isCorrect: false.obs),
  //       AnswerModel(id: 1, title: 'Chelsie', isCorrect: true.obs),
  //       AnswerModel(id: 2, title: 'Manchester UTD', isCorrect: false.obs),
  //       AnswerModel(id: 3, title: 'PSG', isCorrect: false.obs),
  //     ],
  //   ),
  // ];

  Future<void> goToCreateOwnQuestion() async {
    if (Blocs.infoBlock.info!.device!.isSubscribed!) {
      Get.toNamed(NameRouts.createOwnQuestion);
    } else {
      showErrorSnackBar(
        body: 'You must buy premium account to create your own question',
      );
    }
  }

  Future<void> setCorrectAnswer({
    required String answer,
    required CategoryQuestionsModel question,
  }) async {
    showLoadingAlert();
    ApiResult? result = await _composeService.changeCorrectAnswer(
      questionModel: question,
      answer: answer,
    );
    Get.back();
    if (result is ApiResult && result.statusCode == 201) {
      for (var o in question.options!) {
        o.isCorrect(false);
      }
      question.options!.singleWhere((e) => e.option == answer).isCorrect(true);
    } else {
      showErrorSnackBar();
    }
  }
}
