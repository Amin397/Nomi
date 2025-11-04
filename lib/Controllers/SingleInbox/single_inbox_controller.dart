import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/Inbox/single_participant_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleInboxController extends GetxController {
  final InboxService _inboxService = InboxService();

  RxBool isAnswer = true.obs;
  late int index;
  late InboxModel inbox;
  SingleParticipantModel? singleParticipantModel;

  final List<ChartData> chartData = [
    ChartData('Correct', 4, Colors.blue),
    ChartData('Wrong', 5, Colors.pink.shade100),
  ];

  RxDouble fChartWidth = 0.0.obs;
  RxDouble sChartWidth = 0.0.obs;

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    index = Get.arguments['index'];
    inbox = Get.arguments['inbox'];
  }

  void shareAll() {}

  void switchAnswer() {
    if (isAnswer.isTrue) {
      isAnswer(false);
      Future.delayed(const Duration(milliseconds: 150), () {
        fChartWidth(Get.width * .6);
        sChartWidth(Get.width * .35);
      });
    } else {
      isAnswer(true);
      Future.delayed(const Duration(milliseconds: 150), () {
        fChartWidth(0.0);
        sChartWidth(0.0);
      });
    }
  }

  Future<void> goToSingleClose() async {
    Get.toNamed(NameRouts.singleFriend);
  }

  Future<void> goToSingleParticipants({required String participant}) async {
    showLoadingAlert();
    ApiResult? result = await _inboxService.getSingleParticipant(
      quizToken: inbox.token!,
      participantId: participant,
    );
    Get.back();
    if (result is ApiResult && result.statusCode == 200) {
      singleParticipantModel = SingleParticipantModel.fromJson(result.body!);
      await Get.toNamed(NameRouts.singleFriend,arguments: {
        'singleParticipant':singleParticipantModel
      });
    } else if (result!.statusCode == 400) {
      showErrorSnackBar(body: result.body!['message']);
    } else {
      showErrorSnackBar();
    }
  }
}

class ChartData {
  final String label;
  final int value;
  final Color color;

  ChartData(this.label, this.value, this.color);
}
