import 'dart:io';
import 'dart:ui';

import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Models/Inbox/quiz_dashboard_model.dart';
import 'package:bestie/Models/Inbox/single_participant_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SingleInboxController extends GetxController {
  final InboxService _inboxService = InboxService();


  final GlobalKey repaintKey = GlobalKey();

  RxBool isAnswer = true.obs;
  RxBool isLoaded = true.obs;
  late int index;
  late InboxModel inbox;
  late QuizDashboardModel dashboard;
  SingleParticipantModel? singleParticipantModel;
  double totalPercentage = 0.0;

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

  Future<void> shareAll() async {
    try {
      final boundary = repaintKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;

      final image = await boundary.toImage(pixelRatio: 3);

      final byteData =
      await image.toByteData(format: ImageByteFormat.png);

      if (byteData == null) return;

      final pngBytes = byteData.buffer.asUint8List();

      // مسیر ذخیره موقت
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/widget_capture.png';

      final file = File(filePath);
      await file.writeAsBytes(pngBytes);

      // اشتراک گذاری
      final params = ShareParams(
        text: 'yourSessionAnalytics'.tr,
        files: [XFile(filePath)],
      );

      final result = await SharePlus.instance.share(params);

      if (result.status == ShareResultStatus.success) {
        debugPrint('Image shared successfully');
      }
    } catch (e) {
      debugPrint('Capture error: $e');
    }
  }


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

  Future<void> goToSingleParticipants({required AnsweredBy answeredBy}) async {
    showLoadingAlert();
    ApiResult? result = await _inboxService.getSingleParticipant(
      quizToken: inbox.token!,
      participantId: answeredBy.deviceId!,
    );
    Get.back();
    if (result is ApiResult && result.statusCode == 200) {
      singleParticipantModel = SingleParticipantModel.fromJson(result.body!);
      await Get.toNamed(
        NameRouts.singleFriend,
        arguments: {
          'singleParticipant': singleParticipantModel,
          'participantNickName': answeredBy.nickname ?? '-',
        },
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
