import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/CreateQuestion/create_question_controller.dart';
import 'package:bestie/Models/Question/create_answer_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateQuestionScreen extends StatelessWidget {
  CreateQuestionScreen({super.key});

  final CreateQuestionController controller = Get.put(
    CreateQuestionController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              buildAppBar(title: ''),
              Expanded(
                child: Container(
                  height: double.maxFinite,
                  width: double.maxFinite,
                  padding: paddingAll16,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(title: 'Create Question'),
                        index: 2,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      animationConfig(
                        widget: buildSubTitle(
                          title:
                              'Add Questions and Answers,only you and your\nfriends can see',
                          align: Alignment.centerLeft,
                          maxLine: 2,
                        ),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .01),
                      animationConfig(
                        widget: buildInfoPart(
                          text:
                              'Custom question is only visible by you and your friends if you send it to them. ',
                          icon: infoIcon,
                        ),
                        index: 4,
                        isVertical: true,
                      ),
                      _buildMainQuestion(),
                      buildInfoPart(
                        text: 'Single Choice question',
                        icon: infoIcon,
                      ),
                      buildButton(
                        func: () {},
                        text: 'Save',
                        margin: EdgeInsets.zero,
                        hasShadow: true,
                        fill: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainQuestion() {
    return Expanded(
      child: Container(
        width: Get.width,
        padding: paddingAll16,
        height: double.maxFinite,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: radiusAll12,
        ),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: AutoSizeText(
                'Create Question',
                maxLines: 1,
                maxFontSize: 20.0,
                minFontSize: 10.0,
                style: TextStyle(fontFamily: 'sfBold', fontSize: 14.0),
              ),
            ),
            SizedBox(height: 8.0),
            SizedBox(
              width: Get.width,
              height: Get.height * .06,
              child: Row(
                children: [
                  AutoSizeText(
                    'Title',
                    maxLines: 2,
                    maxFontSize: 20.0,
                    minFontSize: 10.0,
                    style: TextStyle(
                      color: lightTextColor,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: Get.width * .05),
                  Expanded(
                    child: Container(
                      width: Get.width,
                      height: Get.height * .06,
                      decoration: BoxDecoration(
                        borderRadius: radiusAll10,
                        boxShadow: [
                          BoxShadow(color: accentColor.withOpacity(.3)),
                          BoxShadow(
                            color: Colors.white,
                            blurRadius: 6,
                            spreadRadius: -1,
                          ),
                        ],
                        color: Colors.white10,
                      ),
                      padding: paddingSymmetricH16,
                      child: Center(
                        child: myTextField(
                            controller: controller.quizTitleTextController,
                            hint: 'What is my favorite Color?',
                            textStyle: TextStyle(),
                            formatter: [],
                            onChange: (text){
                              // controller.validateSessionCode(
                              // );
                            }
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.0),
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: AutoSizeText(
                'Create Answers',
                maxLines: 1,
                maxFontSize: 20.0,
                minFontSize: 10.0,
                style: TextStyle(fontFamily: 'sfBold', fontSize: 14.0),
              ),
            ),
            SizedBox(height: 8.0),
            Expanded(
              child: SizedBox(
                width: Get.width,
                height: double.maxFinite,
                child: GetBuilder(
                  id: 'addItem',
                  init: controller,
                  builder: (ctx) {
                    return ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return _buildAnswer(
                          answer: controller.answersList[index],
                          index: index,
                        );
                      },
                      itemCount: controller.answersList.length,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswer({required CreateAnswerModel answer, required int index}) {
    if (answer.id == 0) {
      return InkWell(
        onTap: () {
          controller.addNewAnswer();
        },
        child: Container(
          width: Get.width,
          height: Get.height * .05,
          decoration: BoxDecoration(
            borderRadius: radiusAll8,
            color: accentColor.withOpacity(.3),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Add Answer'),
              SizedBox(width: 8.0),
              Icon(Icons.add),
            ],
          ),
        ),
      );
    } else {
      return Container(
        width: Get.width * .06,
        height: Get.height * .06,
        margin: paddingSymmetricV4,
        child: Obx(
          () => Row(
            children: [
              RadioGroup(
                onChanged: (newValue) {
                  controller.radioGroupValue(newValue);
                },
                groupValue: controller.radioGroupValue.value,
                child: Radio(value: answer.id),
              ),
              Expanded(
                child: Container(
                  width: Get.width,
                  height: Get.height * .06,
                  decoration: BoxDecoration(
                    borderRadius: radiusAll10,
                    boxShadow: [
                      BoxShadow(color: accentColor.withOpacity(.3)),
                      BoxShadow(
                        color: Colors.white,
                        blurRadius: 6,
                        spreadRadius: -1,
                      ),
                    ],
                    color: Colors.white10,
                  ),
                  padding: paddingSymmetricH16,
                  child: Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: AutoSizeText(
                      'answer ${answer.id}',
                      style: TextStyle(
                        color: Colors.blueGrey.withOpacity(.6),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  controller.deleteItem(answer:answer);
                },
                icon: Icon(Icons.delete_forever, color: redColor),
              ),
            ],
          ),
        ),
      );
    }
  }
}
