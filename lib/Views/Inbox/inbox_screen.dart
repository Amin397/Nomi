import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Models/Inbox/inbox_model.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class InboxScreen extends GetView<InboxController> {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: paddingAll16,
        height: Get.height,
        width: Get.width,
        child: SafeArea(
          top: true,
          child: RefreshIndicator(
            child: Column(
              children: [
                animationConfig(
                  widget: _buildSettingPart(),
                  index: 2,
                  isVertical: false,
                  fromLeft: false,
                ),
                animationConfig(
                  widget: buildTitle(title: 'Inbox'.tr),
                  index: 2,
                  isVertical: false,
                  fromLeft: true,
                ),
                animationConfig(
                  widget: buildSubTitle(
                    title: 'inboxDesc'.tr,
                    align: Alignment.centerLeft,
                  ),
                  index: 2,
                  isVertical: false,
                  fromLeft: true,
                ),
                SizedBox(height: Get.height * .02),
                Expanded(
                  child: SizedBox.expand(
                    child: Obx(
                      () => Column(
                        children: [
                          animationConfig(
                            widget: _buildButton(),
                            index: 3,
                            isVertical: true,
                          ),
                          SizedBox(height: Get.height * .02),
                          animationConfig(
                            widget: _buildSearchBox(),
                            index: 4,
                            isVertical: true,
                          ),
                          SizedBox(height: Get.height * .01),
                          Visibility(
                            visible: controller.hasError.value,
                            child: Align(
                              alignment: AlignmentGeometry.centerLeft,
                              child: Text(
                                controller.errorText.value,
                                style: TextStyle(color: redColor),
                              ),
                            ),
                          ),
                          if (controller.hasError.isTrue)
                            SizedBox(height: Get.height * .01),
                          Expanded(
                            child: SizedBox.expand(
                              child: Obx(
                                () => (controller.isLoaded.isTrue)
                                    ? Column(
                                        children: [
                                          Expanded(
                                            child: GetBuilder(
                                              init: controller,
                                              id: 'updateInbox',
                                              builder: (ctx) {
                                                if (controller
                                                    .inboxList
                                                    .isNotEmpty) {
                                                  return SizedBox.expand(
                                                    child: ListView.builder(
                                                      itemCount: controller
                                                          .inboxList
                                                          .length,
                                                      physics:
                                                          const BouncingScrollPhysics(),
                                                      controller: controller
                                                          .scrollController,
                                                      itemBuilder:
                                                          (
                                                            BuildContext
                                                            context,
                                                            int index,
                                                          ) {
                                                            return _buildInboxItem(
                                                              index: index,
                                                              inbox: controller
                                                                  .inboxList[index],
                                                            );
                                                          },
                                                    ),
                                                  );
                                                } else {
                                                  return SizedBox(
                                                    width: Get.width,
                                                    height: Get.height * .05,
                                                    child: Center(
                                                      child: buildInfoPart(
                                                        text:
                                                            'There is no Inbox',
                                                        icon: infoIcon,
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                          AnimatedSwitcher(
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
                                            transitionBuilder:
                                                (child, animation) =>
                                                    ScaleTransition(
                                                      scale: animation,
                                                      child: FadeTransition(
                                                        opacity: animation,
                                                        child: child,
                                                      ),
                                                    ),
                                            child: controller.isLoadMore.isTrue
                                                ? SizedBox(
                                                    width: Get.width,
                                                    key: UniqueKey(),
                                                    height: Get.height * .05,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Lottie.asset(
                                                          loadMoreAnim,
                                                        ),
                                                        Text(
                                                          'loading more ...',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .grey
                                                                .shade600,
                                                            fontSize: 12.0,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : SizedBox(key: UniqueKey()),
                                          ),
                                        ],
                                      )
                                    : apiLoading(),
                              ),
                            ),
                          ),
                          SizedBox(height: Get.height * .1),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            onRefresh: () async {
              controller.isLoaded(false);
              controller.page = 1;
              controller.getAllInbox();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSettingPart() {
    return Align(
      alignment: Alignment.centerRight,
      child: InkWell(
        onTap: () {
          controller.goToSetting();
        },
        child: Container(
          height: Get.height * .045,
          width: Get.height * .045,
          decoration: BoxDecoration(
            gradient: buttonGradiant(),
            boxShadow: shadow(),
            borderRadius: radiusAll6,
          ),
          child: Center(
            child: Icon(
              Icons.settings_rounded,
              color: Colors.white,
              size: 25.0,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: Get.width,
      height: Get.height * .08,
      child: InkWell(
        onTap: () {
          controller.answerNewQuestion();
        },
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
                            'inboxButtonText'.tr,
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
                    Icon(Icons.add_rounded, color: Colors.white, size: 40.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBox() {
    return Container(
      width: Get.width,
      height: Get.height * .07,
      decoration: BoxDecoration(
        borderRadius: radiusAll10,
        boxShadow: [
          BoxShadow(color: accentColor.withOpacity(.3)),
          BoxShadow(color: Colors.white, blurRadius: 6, spreadRadius: -1),
        ],
        color: Colors.white10,
      ),
      padding: paddingSymmetricH16,
      child: Center(
        child: myTextField(
          controller: controller.quizTokenTextController,
          hint: 'inboxSearchHint'.tr,
          textStyle: TextStyle(),
          formatter: [],
          onSubmitted: (value) {
            controller.answerNewQuestion();
          },
          onChange: (text) {
            // controller.validateSessionCode();
          },
        ),
      ),
    );
  }

  Widget _buildInboxItem({required InboxModel inbox, required int index}) {
    return Dismissible(
      key: Key(index.toString()),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        bool delete = false;
        bool? canDelete = await controller.showDeleteConfirmAlert();



        print(canDelete);
        if(canDelete is bool && canDelete){
          delete = await controller.deleteQuizLink(inbox: inbox);
        }

        return delete;
      },
      background: Center(
        child: Container(
          decoration: BoxDecoration(
            color: wrongColor,
            borderRadius: radiusAll12,
          ),
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 20),
          margin: paddingSymmetricV6,
          child: Icon(Icons.delete, color: Colors.white),
        ),
      ),
      onDismissed: (direction) {
        showSuccessSnackBar(body: 'deleteSuccess'.tr);
      },
      child: InkWell(
        onTap: () {
          controller.goToSingleInbox(index: index, inbox: inbox);
        },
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
                          border: Border.all(color: lightTextColor, width: .7),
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
                                    alignment: Alignment.bottomLeft,
                                    child: Hero(
                                      tag: 'inboxTitle-$index',
                                      child: Material(
                                        type: MaterialType.transparency,
                                        child: AutoSizeText(
                                          inbox.title ?? '',
                                          maxLines: 1,
                                          maxFontSize: 20.0,
                                          minFontSize: 10.0,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontSize: 16.0,
                                          ),
                                        ),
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
                                      "#${inbox.token}",
                                      maxLines: 1,
                                      maxFontSize: 20.0,
                                      minFontSize: 10.0,
                                      style: TextStyle(color: lightTextColor),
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
