import 'dart:math';

import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/src/widgets/editable_text.dart';
import 'package:get/get.dart';

class SingleSessionController extends GetxController {
  late InboxSessionModel? sessionModel;
  List<YourAnswers> answersList = [];

  final InboxService _inboxService = InboxService();

  TextEditingController userNickNameTextController = TextEditingController();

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
      if(userNickNameTextController.text.isNotEmpty){
        showLoadingAlert();
        ApiResult? result = await _inboxService.submitAnswers(
          quizToken: sessionModel!.token!,
          answers: answersList,
          nickName:userNickNameTextController.text.trim(),
        );
        Get.back();
        if (result is ApiResult && result.statusCode == 201) {
          Get.back();
          showSuccessSnackBar(
            body:
            'Thank you for your response. Your responses will be sent to the user.',
          );
        } else if (result!.statusCode == 400) {
          showErrorSnackBar(body: result.body['message']);
        }
      }else{
        showErrorSnackBar(body: 'Please enter your Nickname');
      }

    } else {
      showErrorSnackBar(body: 'Please answer all questions.');
    }
  }


  @override
  void onClose() {
    userNickNameTextController.dispose();
    super.onClose();
  }
}

class YourAnswers {
  String answer;
  String questionId;

  YourAnswers({required this.answer, required this.questionId});
}
