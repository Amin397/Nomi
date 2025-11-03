import 'dart:math';

import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:get/get.dart';

class SingleSessionController extends GetxController {
  late InboxSessionModel? sessionModel;
  List<YourAnswers> answersList = [];

  final InboxService _inboxService = InboxService();

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  void initData() {
    sessionModel = Get.arguments['session'];

    for (var o in sessionModel!.questionFullInfo!) {
      o.questionFullInfoDoc!.options!
          .singleWhere((e) => e.option == o.correctAnswer)
          .isCorrect(true);
    }
  }

  Future<void> submitAnswers() async {
    if (answersList.length == sessionModel!.questionFullInfo!.length) {
      showLoadingAlert();
      ApiResult? result = await _inboxService.submitAnswers(
        quizToken: sessionModel!.token!,
        answers: answersList,
      );
      Get.back();
      if(result is ApiResult && result.statusCode == 201){
        Get.back(result: true);
        Future.delayed(const Duration(seconds: 2) , (){
          showSuccessSnackBar(body: result.body!['message']);
        });
      }else if(result!.statusCode == 400){
        showErrorSnackBar(body: result.body['message']);
      }
    } else {
      showErrorSnackBar(body: 'Please answer all questions.');
    }
  }
}

class YourAnswers {
  String answer;
  String questionId;

  YourAnswers({required this.answer, required this.questionId});
}
