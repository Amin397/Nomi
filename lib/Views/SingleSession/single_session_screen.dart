import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleSession/single_session_controller.dart';
import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleSessionScreen extends StatelessWidget {
  SingleSessionScreen({super.key});

  final SingleSessionController controller = Get.put(SingleSessionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              buildAppBar(title: 'Inbox'),
              Expanded(
                child: Container(
                  width: Get.width,
                  height: double.maxFinite,
                  margin: paddingAll16,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(
                          title: controller.sessionModel!.title ?? '',
                        ),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .01),
                      animationConfig(
                        widget: buildSubTitle(
                          title: 'questions'.tr,
                          align: Alignment.centerLeft,
                        ),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .02),
                      Expanded(
                        child: SizedBox.expand(
                          child: MediaQuery.removePadding(
                            context: context,
                            removeTop: true,
                            child: ListView.separated(
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                    return Divider();
                                  },
                              physics: const BouncingScrollPhysics(),
                              itemCount: controller
                                  .sessionModel!
                                  .questionFullInfo!
                                  .length,
                              itemBuilder: (BuildContext context, int index) {
                                return _buildItem(
                                  index: index,
                                  question: controller
                                      .sessionModel!
                                      .questionFullInfo![index],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: Get.height * .01),
              animationConfig(
                widget: buildButton(
                  func: () {
                    controller.submitAnswers();
                  },
                  text: 'Submit Your Answers',
                  fill: true,
                ),
                index: 4,
                isVertical: true,
              ),
              SizedBox(height: Get.height * .01),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem({required int index, required QuestionFullInfo question}) {
    return Container(
      width: Get.width,
      margin: EdgeInsets.only(bottom: 8.0),
      child: Column(
        children: [
          Container(
            width: Get.width,
            padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
            decoration: BoxDecoration(
              color: lightBgColor,
              borderRadius: radiusAll4,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                question.questionFullInfoDoc!.questionText ?? '',
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: lightBgColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(6.0)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.8,
                ),
                itemCount: question.questionFullInfoDoc!.options!.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  OptionModel answer =
                      question.questionFullInfoDoc!.options![index];
                  return InkWell(
                    onTap: () {
                      if (question.questionFullInfoDoc!.options!.any(
                        (e) => e.isYourAnswer!.isTrue,
                      )) {
                      } else {
                        answer.isYourAnswer!(true);
                        controller.answersList.add(
                          YourAnswers(
                            answer: answer.option!,
                            questionId: question.questionFullInfoDoc!.id!,
                          ),
                        );
                      }
                    },
                    child: Obx(
                      () => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration:
                            (answer.isCorrect.isTrue &&
                                question.questionFullInfoDoc!.options!.any(
                                  (e) => e.isYourAnswer!.isTrue,
                                ))
                            ? BoxDecoration(
                                borderRadius: radiusAll6,
                                gradient: buttonGradiant(),
                              )
                            : BoxDecoration(
                                borderRadius: radiusAll6,
                                color: Colors.white,
                              ),
                        margin: paddingAll4,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            if (answer.isCorrect.isTrue)
                              Container(
                                height: double.maxFinite,
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                  color: Colors.white54,
                                  borderRadius: radiusAll6,
                                ),
                              ),
                            if (answer.isYourAnswer!.isTrue &&
                                question.questionFullInfoDoc!.options!.any(
                                  (e) => e.isYourAnswer!.isTrue,
                                ))
                              animationConfig(
                                widget: Align(
                                  alignment: AlignmentGeometry.topLeft,
                                  child: Container(
                                    width: 40.0,
                                    height: 40.0,

                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                      boxShadow: shadow(),
                                    ),
                                    margin: paddingAll4,
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                index: 5,
                                isVertical: true,
                              ),
                            Center(
                              child: AutoSizeText(
                                answer.option ?? '--',
                                maxLines: 2,
                                maxFontSize: 20.0,
                                minFontSize: 10.0,
                                style: TextStyle(
                                  color:
                                      (answer.isCorrect.isTrue &&
                                          question.questionFullInfoDoc!.options!
                                              .any(
                                                (e) => e.isYourAnswer!.isTrue,
                                              ))
                                      ? Colors.white
                                      : lightTextColor,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
