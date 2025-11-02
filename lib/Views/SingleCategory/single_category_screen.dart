import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleCategory/single_category_controller.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/Question/question_model.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SingleCategoryScreen extends StatelessWidget {
  SingleCategoryScreen({super.key});

  final SingleCategoryController controller = Get.put(
    SingleCategoryController(ComposeService()),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              buildAppBar(title: 'compose'.tr),
              Expanded(
                child: Container(
                  height: double.maxFinite,
                  width: Get.width,
                  padding: paddingAll16,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(
                          title: controller.category.title ?? '',
                        ),
                        index: 2,
                        isVertical: false,
                        fromLeft: false,
                      ),
                      animationConfig(
                        widget: buildSubTitle(
                          title: 'singleCategorySubText'.tr,
                          align: Alignment.centerLeft,
                        ),
                        index: 2,
                        isVertical: false,
                        fromLeft: false,
                      ),
                      SizedBox(height: Get.height * .02),
                      animationConfig(
                        widget: _buildButton(),
                        index: 3,
                        isVertical: true,
                      ),
                      SizedBox(height: Get.height * .02),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: AutoSizeText(
                          'questions'.tr,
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
                      animationConfig(
                        widget: buildInfoPart(
                          text: 'tapOnQuestions'.tr,
                          icon: infoIcon,
                        ),
                        index: 3,
                        isVertical: true,
                      ),
                      SizedBox(height: Get.height * .01),
                      Expanded(
                        child: SizedBox(
                          height: double.maxFinite,
                          width: Get.width,
                          child: Obx(
                            () => (controller.isLoaded.isTrue)
                                ? (controller.questionList.isNotEmpty)
                                      ? ListView.separated(
                                          separatorBuilder:
                                              (
                                                BuildContext context,
                                                int index,
                                              ) {
                                                return Divider();
                                              },
                                          itemCount:
                                              controller.questionList.length,
                                          physics:
                                              const BouncingScrollPhysics(),
                                          itemBuilder:
                                              (
                                                BuildContext context,
                                                int index,
                                              ) {
                                                return _buildItem(
                                                  question: controller
                                                      .questionList[index],
                                                  index: index,
                                                );
                                              },
                                        )
                                      : emptyListWidget(
                                          text: 'There is no question',
                                        )
                                : apiLoading(),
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
    );
  }

  Widget _buildButton() {
    return InkWell(
      onTap: () {
        controller.goToCreateOwnQuestion();
      },
      child: Container(
        width: Get.width,
        height: Get.height * .08,
        padding: paddingSymmetricH16,
        decoration: BoxDecoration(
          gradient: buttonGradiant(),
          boxShadow: shadow(),
          borderRadius: radiusAll8,
        ),
        child: Row(
          children: [
            Container(
              width: 40.0,
              height: 40.0,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: radiusAll4,
              ),
              padding: paddingAll8,
              child: SvgPicture.asset(chatIcon, color: Colors.white),
            ),
            SizedBox(width: 12.0),
            Expanded(
              child: SizedBox.expand(
                child: Column(
                  children: [
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: AutoSizeText(
                            'createOwnQuestion'.tr,
                            maxLines: 1,
                            maxFontSize: 20.0,
                            minFontSize: 10.0,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: SizedBox.expand(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: AutoSizeText(
                            'premiumOnly'.tr,
                            maxLines: 1,
                            maxFontSize: 20.0,
                            minFontSize: 10.0,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Icon(Icons.arrow_forward_rounded, size: 20.0, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildItem({
    required CategoryQuestionsModel question,
    required int index,
  }) {
    return SizedBox(
      width: Get.width,
      child: Obx(
        () => Column(
          children: [
            Container(
              width: Get.width,
              padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
              decoration: BoxDecoration(
                color: lightBgColor,
                borderRadius: radiusAll4,
              ),
              child: Row(
                children: [
                  SizedBox(
                    height: 40.0,
                    width: 40.0,
                    child: Checkbox(
                      value: question.isAdded.value,
                      onChanged: (newValue) {
                        if (question.isAdded.isTrue) {
                          question.isAdded.toggle();
                          Blocs.sessionBloc.removeQuiz(quiz: question);
                        } else {
                          if (question.options!.any(
                            (e) => e.isCorrect.isTrue,
                          )) {
                            question.isAdded.toggle();
                            Blocs.sessionBloc.addQuiz(newQuiz: question);
                          } else {
                            showErrorSnackBar(
                              body:
                                  'To select this question, you must specify the correct answer.',
                            );
                          }
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        question.isExpanded.toggle();
                      },
                      child: SizedBox(
                        width: double.maxFinite,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            question.questionText ?? '',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      question.isExpanded.toggle();
                    },
                    child: Icon(
                      (question.isExpanded.isTrue)
                          ? Icons.arrow_drop_up
                          : Icons.arrow_drop_down,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: lightBgColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(6.0),
                ),
              ),
              child: AnimatedCrossFade(
                duration: const Duration(milliseconds: 250),
                firstChild: const SizedBox.shrink(),
                secondChild: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.8,
                    ),
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (BuildContext context, int index) {
                      OptionModel answer = question.options![index];
                      return InkWell(
                        onTap: () {
                          controller.setCorrectAnswer(
                            answer: answer.option!,
                            question: question,
                          );
                        },
                        child: Obx(
                          () => AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: (answer.isCorrect.isTrue)
                                ? BoxDecoration(
                                    borderRadius: radiusAll6,
                                    gradient: buttonGradiant(),
                                  )
                                : BoxDecoration(
                                    borderRadius: radiusAll6,
                                    color: Colors.white,
                                  ),
                            margin: paddingAll4,
                            child: Center(
                              child: AutoSizeText(
                                answer.option ?? '--',
                                maxLines: 2,
                                maxFontSize: 20.0,
                                minFontSize: 10.0,
                                style: TextStyle(
                                  color: (answer.isCorrect.isTrue)
                                      ? Colors.white
                                      : lightTextColor,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: question.options!.length,
                  ),
                ),
                crossFadeState: question.isExpanded.isTrue
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
