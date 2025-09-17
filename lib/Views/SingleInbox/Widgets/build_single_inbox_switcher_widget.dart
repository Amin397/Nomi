import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildSingleInboxSwitcherWidget extends GetView<SingleInboxController> {
  const BuildSingleInboxSwitcherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.switchAnswer();
      },
      child: Container(
        height: Get.height * .08,
        width: Get.width,
        padding: paddingAll8,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: radiusAll12,
        ),
        child: Obx(
          () => Stack(
            children: [
              AnimatedAlign(
                alignment: (controller.isAnswer.isTrue)
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                duration: const Duration(milliseconds: 150),
                child: Container(
                  width: Get.width * .4,
                  height: double.maxFinite,
                  decoration: BoxDecoration(
                    gradient: buttonGradiant(),
                    borderRadius: radiusAll8,
                  ),
                ),
              ),
              SizedBox.expand(
                child: Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Center(
                          child: AutoSizeText(
                            'answer'.tr,
                            maxLines: 1,
                            maxFontSize: 20.0,
                            minFontSize: 10.0,
                            style: TextStyle(
                              color: (controller.isAnswer.isTrue)
                                  ? Colors.white
                                  : lightTextColor,
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Center(
                          child: AutoSizeText(
                            'analytics'.tr,
                            maxLines: 1,
                            maxFontSize: 20.0,
                            minFontSize: 10.0,
                            style: TextStyle(
                              color: (controller.isAnswer.isFalse)
                                  ? Colors.white
                                  : lightTextColor,
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
