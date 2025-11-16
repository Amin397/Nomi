import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/Inbox/quiz_dashboard_model.dart';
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
  RxBool isLoaded = true.obs;
  late int index;
  late InboxModel inbox;
  late QuizDashboardModel dashboard;
  SingleParticipantModel? singleParticipantModel;
  double totalPercentage = 0.0;

  final List<ChartData> chartData = [
    ChartData('Correct', 4, Colors.blue),
    ChartData('Wrong', 5, Colors.pink.shade100),
  ];

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    index = Get.arguments['index'];
    inbox = Get.arguments['inbox'];

    ApiResult? result = await _inboxService.getDashboard();

    if (result is ApiResult && result.statusCode == 200) {
      List<QuizDashboardModel> dashboardsList = [];
      dashboardsList = QuizDashboardModel.listFromJson(result.body!);
      dashboard = dashboardsList.singleWhere((e) => e.token == inbox.token);
      totalPercentage = calculateTotalPercentage();
      isLoaded(true);
    } else {
      showErrorSnackBar();
    }
  }

  void shareAll() {}

  void switchAnswer() {
    if (isAnswer.isTrue) {
      isAnswer(false);
      for (var o in dashboard.questions!) {
        o.fChartWidth!((o.totalCorrect! / o.totalParticipants!));
        o.sChartWidth!(
          (o.totalParticipants! - o.totalCorrect!) / o.totalParticipants!,
        );
      }
    } else {
      isAnswer(true);
      for (var o in dashboard.questions!) {
        o.fChartWidth!(0.0);
        o.sChartWidth!(0.0);
      }
    }
  }

  double calculateTotalPercentage() {
    int totalCorrect = 0;

    for (var q in dashboard.questions!) {
      totalCorrect += q.totalCorrect!;
    }

    if (dashboard.questions!.length == 0) return 0;

    double percentage = (totalCorrect / dashboard.questions!.length) * 100;
    return percentage;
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
      await Get.toNamed(
        NameRouts.singleFriend,
        arguments: {'singleParticipant': singleParticipantModel},
      );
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
