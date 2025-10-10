import 'package:bestie/Models/Question/question_model.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:get/get.dart';

class SingleCategoryController extends GetxController {
  List<QuestionModel> questionList = [
    QuestionModel(
      id: 0,
      title: 'What is my favorite color?',
      isExpanded: false.obs,
      answers: [
        AnswerModel(id: 0, title: 'Red', isCorrect: false.obs),
        AnswerModel(id: 1, title: 'Blue', isCorrect: true.obs),
        AnswerModel(id: 2, title: 'Green', isCorrect: false.obs),
        AnswerModel(id: 3, title: 'Yellow', isCorrect: false.obs),
      ],
    ),
    QuestionModel(
      id: 1,
      title: 'What is my favorite football team?',
      isExpanded: false.obs,
      answers: [
        AnswerModel(id: 0, title: 'Barcelona', isCorrect: false.obs),
        AnswerModel(id: 1, title: 'Chelsie', isCorrect: true.obs),
        AnswerModel(id: 2, title: 'Manchester UTD', isCorrect: false.obs),
        AnswerModel(id: 3, title: 'PSG', isCorrect: false.obs),
      ],
    ),
  ];

  Future<void> goToCreateOwnQuestion() async{
    Get.toNamed(NameRouts.createOwnQuestion);
  }
}
