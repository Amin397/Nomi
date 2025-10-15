import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/CreateOwnQuestion/create_own_question_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateOwnQuestionScreen extends StatelessWidget {
  CreateOwnQuestionScreen({super.key});

  final CreateOwnQuestionController controller = Get.put(
    CreateOwnQuestionController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: paddingAll16,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.clear),
                ),
              ),
              SizedBox(height: Get.height * .01),
              animationConfig(
                widget: buildTitle(title: 'createQuestion'.tr),
                index: 2,
                isVertical: true,
              ),
              animationConfig(
                widget: buildSubTitle(
                  title: 'createQuestionSub'.tr,
                  maxLine: 3,
                ),
                index: 2,
                isVertical: true,
              ),

              SizedBox(height: Get.height * .02),
              animationConfig(
                widget: buildInfoPart(
                  text: 'createQuestionInfo'.tr,
                  icon: infoIcon,
                ),
                index: 3,
                isVertical: true,
              ),

              SizedBox(height: Get.height * .02),
              Align(
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'createQuestion'.tr,
                  maxLines: 1,
                  maxFontSize: 20.0,
                  minFontSize: 10.0,
                  style: TextStyle(
                    fontFamily: 'sfBold',
                    fontSize: 14.0,
                  ),
                ),
              ),

              SizedBox(height: Get.height * .01),

            ],
          ),
        ),
      ),
    );
  }
}
