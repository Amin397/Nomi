import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BuildInboxAnswersWidget extends GetView<SingleInboxController> {
  const BuildInboxAnswersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: animationConfig(
        widget: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ListView.builder(
            itemCount: controller.inbox.answeredBy!.length,
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return _buildInboxItem(index: index, answerBy:controller.inbox.answeredBy![index]);
            },
          ),
        ),
        index: 3,
        isVertical: false,
        fromLeft: false,
      ),
    );
  }

  Widget _buildInboxItem({required AnsweredBy answerBy, required int index}) {
    return GestureDetector(
      onTap: () {
        // controller.goToSingleInbox(index: index, title: 'Close Friends');
      },
      child: (index == 2)
          ? Container(
              margin: paddingSymmetricV8,
              width: Get.width,
              height: Get.height * .08,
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
                                  'singleInboxButtonText'.tr,
                                  maxLines: 3,
                                  maxFontSize: 20.0,
                                  minFontSize: 10.0,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SvgPicture.asset(
                            shareIcon,
                            height: 35.0,
                            width: 35.0,
                          ),
                          SizedBox(width: Get.width * .025),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          : InkWell(
              onTap: () {
                controller.goToSingleClose();
              },
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              child: Container(
                width: Get.width,
                height: Get.height * .08,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: radiusAll12,
                ),
                margin: EdgeInsets.only(bottom: Get.height * .01),
                padding: paddingSymmetricH8,
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: double.maxFinite,
                        width: double.maxFinite,
                        child: Row(
                          children: [
                            Container(
                              width: Get.height * .05,
                              height: Get.height * .05,
                              decoration: BoxDecoration(
                                borderRadius: radiusAll8,
                                border: Border.all(
                                  color: lightTextColor,
                                  width: .7,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(chatIcon, height: 23.0),
                              ),
                            ),
                            SizedBox(width: Get.width * .03),
                            Expanded(
                              child: SizedBox(
                                height: double.maxFinite,
                                width: double.maxFinite,
                                child: Column(
                                  children: [
                                    Flexible(
                                      flex: 1,
                                      child: SizedBox(
                                        height: double.maxFinite,
                                        width: double.maxFinite,
                                        child: Align(
                                          alignment:
                                              Alignment.bottomLeft,
                                          child: AutoSizeText(
                                            answerBy.deviceId??'-',
                                            maxLines: 1,
                                            maxFontSize: 20.0,
                                            minFontSize: 10.0,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                              fontSize: 16.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      flex: 1,
                                      child: SizedBox(
                                        height: double.maxFinite,
                                        width: double.maxFinite,
                                        child: Align(
                                          alignment: Alignment.topLeft,
                                          child: AutoSizeText(
                                            '22.08.2025',
                                            maxLines: 1,
                                            maxFontSize: 20.0,
                                            minFontSize: 10.0,
                                            style: TextStyle(
                                              color: lightTextColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: Get.width * .02),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: lightTextColor,
                      size: 20.0,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
