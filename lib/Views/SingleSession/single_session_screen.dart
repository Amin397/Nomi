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
    return Obx(
      () => Container(
        width: Get.width,
        margin: EdgeInsets.only(bottom: 8.0),
        child: Column(
          children: [
            Container(
              width: Get.width,
              padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
              decoration: BoxDecoration(
                color:
                    question.questionFullInfoDoc!.options!.any(
                      (e) => e.isYourAnswer!.isTrue && e.isCorrect == false,
                    )
                    ? Colors.red.withOpacity(
                        0.2,
                      ) // اگر جواب اشتباه داده → کل باکس قرمز
                    : lightBgColor,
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
                color:
                    question.questionFullInfoDoc!.options!.any(
                      (e) => e.isYourAnswer!.isTrue && e.isCorrect == false,
                    )
                    ? Colors.red.withOpacity(
                        0.2,
                      ) // اگر جواب اشتباه داده → کل باکس قرمز
                    : lightBgColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(6.0),
                ),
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
                      child: Obx(() {
                        final bool isSelected = answer.isYourAnswer == true;
                        final bool isCorrect = answer.isCorrect == true;

                        // آیا کاربر پاسخی داده؟
                        final bool hasAnswered = question
                            .questionFullInfoDoc!
                            .options!
                            .any((e) => e.isYourAnswer!.isTrue);

                        // پیدا کردن گزینه صحیح با مقایسه id امن‌تر است (نه متن)
                        final correctOption = question
                            .questionFullInfoDoc!
                            .options!
                            .firstWhere((e) => e.isCorrect == true);

                        // اگر مدل شما id دارد بهتر است اینجا با id مقایسه کنید:
                        final bool isThisCorrectOption =
                            correctOption.option == answer.option;

                        BoxDecoration box;

                        if (!hasAnswered) {
                          // 🔥 هنوز جواب نداده → هیچ چیزی مشخص نشه
                          box = BoxDecoration(
                            borderRadius: radiusAll6,
                            color: Colors.white,
                          );
                        } else if (isSelected && isCorrect) {
                          // انتخاب درست
                          box = BoxDecoration(
                            borderRadius: radiusAll6,
                            gradient: buttonGradiant(),
                          );
                        } else if (isSelected && !isCorrect) {
                          // انتخاب اشتباه
                          box = BoxDecoration(
                            borderRadius: radiusAll6,
                            color: Colors.red,
                          );
                        } else if (!isSelected && isThisCorrectOption) {
                          // جواب درست، وقتی جواب داده شده
                          box = BoxDecoration(
                            borderRadius: radiusAll6,
                            color: accentColor.withOpacity(.5),
                          );
                        } else {
                          // سایر گزینه‌ها
                          box = BoxDecoration(
                            borderRadius: radiusAll6,
                            color: Colors.white,
                          );
                        }

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: paddingAll4,
                          decoration: box,
                          child: Center(
                            child: AutoSizeText(
                              answer.option ?? '--',
                              maxLines: 2,
                              maxFontSize: 20,
                              minFontSize: 10,
                              style: TextStyle(
                                // این خط مهمه: اگر کاربر جواب داده و یا این گزینه خودش انتخاب‌شده یا این گزینه، گزینهٔ صحیح است -> متن سفید
                                color:
                                    (hasAnswered &&
                                        (isSelected || isThisCorrectOption))
                                    ? Colors.white
                                    : lightTextColor,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      }),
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
}
