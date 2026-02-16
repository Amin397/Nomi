import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Models/Inbox/quiz_dashboard_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BuildInboxAnalyticsWidget extends GetView<SingleInboxController> {
  const BuildInboxAnalyticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Obx(
        () => (controller.isLoaded.isTrue)
            ? RepaintBoundary(
                key: controller.repaintKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      animationConfig(
                        widget: _buildReviewWidget(),
                        index: 2,
                        isVertical: true,
                      ),
                      SizedBox(height: 12.0),
                      animationConfig(
                        widget: _buildShareResult(),
                        index: 4,
                        isVertical: true,
                      ),
                      SizedBox(height: 12.0),
                      ListView.separated(
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider();
                        },
                        itemCount: controller.inbox.questionIds!.length,
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          return animationConfig(
                            widget: _buildChartPart(
                              question: controller.dashboard.questions![index],
                            ),
                            index: index + 2,
                            isVertical: true,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              )
            : apiLoading(),
      ),
    );
  }

  Widget _buildReviewWidget() {
    return SizedBox(
      width: Get.width,
      height: Get.height * .14,
      child: Row(
        children: [
          _buildReviewItem(
            title: 'answeredYet'.tr,
            value: controller.inbox.totalParticipants.toString(),
          ),
          SizedBox(width: Get.width * .05),
          _buildReviewItem(
            title: 'overallCorrectAnswers'.tr,
            value: '${controller.totalPercentage.toStringAsFixed(1)}%',
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem({required String title, required String value}) {
    return Flexible(
      flex: 1,
      child: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        padding: paddingAll6,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: radiusAll12,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoSizeText(
              value,
              maxLines: 1,
              maxFontSize: 40.0,
              minFontSize: 10.0,
              style: TextStyle(fontSize: 36.0, fontFamily: 'sfBold'),
            ),
            SizedBox(height: Get.height * .01),
            AutoSizeText(
              title,
              maxLines: 1,
              maxFontSize: 20.0,
              minFontSize: 10.0,
              style: TextStyle(
                color: accentColor,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartPart({required Question question}) {
    return Container(
      height: Get.height * .23,
      width: Get.width,
      padding: paddingAll12,
      decoration: BoxDecoration(color: Colors.white, borderRadius: radiusAll12),
      child: Obx(
        () => Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                question.title ?? '',
                maxLines: 1,
                maxFontSize: 20.0,
                minFontSize: 10.0,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 4.0),
            Align(
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                '${question.totalCorrect} out of ${question.totalParticipants} answered correctly',
                maxLines: 1,
                maxFontSize: 20.0,
                minFontSize: 10.0,
                style: TextStyle(color: accentColor, fontSize: 16.0),
              ),
            ),
            SizedBox(height: 4.0),
            Expanded(
              child: Container(
                height: double.maxFinite,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(color: accentColor, width: 1.5),
                    bottom: BorderSide(color: accentColor, width: 1.5),
                  ),
                ),
                child: Column(
                  children: [
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Center(
                          child: Row(
                            children: [
                              if (!question.fChartWidth!.isNaN)
                                SizedBox(
                                  child: LinearProgressIndicator(
                                    value: question.fChartWidth!.value,
                                    backgroundColor: Colors.white,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(10.0),
                                    ),
                                    color: accentColor,
                                  ),
                                  width: Get.width * .8,
                                  height: Get.height * .02,
                                ),
                              SizedBox(width: Get.width * .01),
                              Expanded(
                                child: SizedBox(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      question.totalCorrect.toString(),
                                      style: TextStyle(
                                        color: accentColor,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Center(
                          child: Row(
                            children: [
                              if (!question.sChartWidth!.isNaN)
                                SizedBox(
                                  child: LinearProgressIndicator(
                                    value: question.sChartWidth!.value,
                                    backgroundColor: Colors.white,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(10.0),
                                    ),
                                    color: wrongBgColor,
                                  ),
                                  width: Get.width * .8,
                                  height: Get.height * .02,
                                ),
                              SizedBox(width: Get.width * .01),
                              Expanded(
                                child: SizedBox.expand(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      (question.totalParticipants! -
                                              question.totalCorrect!)
                                          .toString(),
                                      style: TextStyle(
                                        color: redColor,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 4.0),
            SizedBox(
              width: double.maxFinite,
              height: Get.height * .025,
              child: Row(
                children: List.generate(
                  question.totalParticipants! + 1,
                  (int index) => Flexible(
                    flex: 1,
                    child: SizedBox.expand(
                      child: Align(
                        alignment: (index == 0)
                            ? Alignment.centerLeft
                            : (index == question.totalParticipants!)
                                ? Alignment.centerRight
                                : Alignment.center,
                        child: Text(index.toString()),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShareResult() {
    return Container(
      margin: paddingSymmetricV8,
      width: Get.width,
      height: Get.height * .065,
      child: Stack(
        children: [
          Container(
            width: Get.width,
            height: Get.height * .08,
            decoration: BoxDecoration(
              gradient: buttonGradiant(),
              boxShadow: shadow(),
              borderRadius: radiusAll8,
            ),
          ),
          DottedBorder(
            options: RoundedRectDottedBorderOptions(
              dashPattern: [12, 10],
              color: Colors.white,
              strokeWidth: 4,
              radius: Radius.circular(6.0),
              strokeCap: StrokeCap.round,
            ),
            child: Container(
              margin: paddingAll6,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: paddingSymmetricH8,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: AutoSizeText(
                          'shareAllResult'.tr,
                          maxLines: 3,
                          maxFontSize: 20.0,
                          minFontSize: 10.0,
                          style: TextStyle(color: Colors.white, fontSize: 15.0),
                        ),
                      ),
                    ),
                  ),
                  SvgPicture.asset(shareBoxIcon, height: 35.0, width: 35.0),
                  SizedBox(width: Get.width * .025),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
