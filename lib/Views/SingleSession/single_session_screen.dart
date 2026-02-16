import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleSession/single_session_controller.dart';
import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
              _buildAppBar(
                title: '',
                actionTitle: 'sendButton'.tr,
                boxColor: bgDarkColor,
                iconWidget: SvgPicture.asset(shareIcon),
                onTap: () {
                  controller.submitAnswers();
                },
                buttonMargin: EdgeInsets.only(left: Get.width * .15, top: 15.0),
              ),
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
                      Container(
                        width: Get.width,
                        height: Get.height * .07,
                        decoration: BoxDecoration(
                          borderRadius: radiusAll10,
                          boxShadow: [
                            // This shadow creates the dark, inset effect.
                            BoxShadow(color: accentColor.withOpacity(.3)),
                            // This shadow creates a subtle highlight.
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
                            controller: controller.userNickNameTextController,
                            hint: 'enterNickName'.tr,
                            textStyle: TextStyle(),
                            formatter: [],
                          ),
                        ),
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
                                  .sessionModel!.questionFullInfo!.length,
                              itemBuilder: (BuildContext context, int index) {
                                return _buildItem(
                                  index: index,
                                  question: controller
                                      .sessionModel!.questionFullInfo![index],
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(
      {required String title,
      Function? onTap,
      String? actionTitle,
      Widget? iconWidget,
      EdgeInsets? buttonMargin,
      Color? boxColor}) {
    return Container(
      width: Get.width,
      height: Get.height * .065,
      padding: paddingSymmetricH12,
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: InkWell(
              onTap: () {
                Get.back();
              },
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              child: SizedBox(
                height: double.maxFinite,
                width: double.maxFinite,
                child: Row(
                  children: [
                    Icon(Icons.arrow_back, size: 20.0),
                    SizedBox(width: 4.0),
                    Expanded(
                      child: SizedBox(
                        height: double.maxFinite,
                        width: double.maxFinite,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: AutoSizeText(
                            title,
                            maxLines: 1,
                            maxFontSize: 20.0,
                            minFontSize: 10.0,
                            style: TextStyle(
                              color: mainTextColor,
                              fontSize: 18.0,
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
          if (onTap is Function)
            Flexible(
              flex: 1,
              child: InkWell(
                onTap: () {
                  onTap();
                },
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
                child: SizedBox(
                  width: double.maxFinite,
                  height: double.maxFinite,
                  child: GetBuilder(
                    init: controller,
                    id: 'sessionSendButton',
                    builder: (ctx) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: buttonMargin,
                        decoration: BoxDecoration(
                            gradient: (controller.answersList.length !=
                                    controller
                                        .sessionModel!.questionFullInfo!.length)
                                ? null
                                : buttonGradiant(),
                            borderRadius: radiusAll6,
                            // boxShadow: shadow(),
                            color: boxColor),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            iconWidget!,
                            SizedBox(width: 8.0),
                            AutoSizeText(
                              actionTitle!,
                              maxLines: 1,
                              maxFontSize: 20.0,
                              minFontSize: 10.0,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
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
                color: question.questionFullInfoDoc!.options!.any(
                  (e) => e.isYourAnswer!.isTrue && e.isCorrect == false,
                )
                    ? Colors.red.withOpacity(
                        0.2,
                      ) // اگر جواب اشتباه داده → کل باکس قرمز
                    : lightBgColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(4.0)),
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
                color: question.questionFullInfoDoc!.options!.any(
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
                          controller.update(['sessionSendButton']);
                        }
                      },
                      child: Obx(() {
                        final bool isSelected = answer.isYourAnswer == true;
                        final bool isCorrect = answer.isCorrect == true;

                        // آیا کاربر پاسخی داده؟
                        final bool hasAnswered = question
                            .questionFullInfoDoc!.options!
                            .any((e) => e.isYourAnswer!.isTrue);

                        // پیدا کردن گزینه صحیح با مقایسه id امن‌تر است (نه متن)
                        final correctOption = question
                            .questionFullInfoDoc!.options!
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
                                color: (hasAnswered &&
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
