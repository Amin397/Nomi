import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Models/Category/category_model.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class ComposeScreen extends GetView<ComposeController> {
  const ComposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: SafeArea(
          child: Obx(
            () => (controller.isLoaded.isTrue)
                ? Column(
                    children: [
                      SizedBox(height: 16.0),
                      Row(
                        children: [
                          Expanded(
                            child: animationConfig(
                              widget: Padding(
                                padding: paddingSymmetricH16,
                                child: buildTitle(title: 'compose'.tr),
                              ),
                              index: 2,
                              isVertical: false,
                              fromLeft: true,
                            ),
                          ),
                          _buildTrashIcon(),
                        ],
                      ),

                      animationConfig(
                        widget: Padding(
                          padding: paddingSymmetricH16,
                          child: buildSubTitle(
                            title: 'answerQuestion'.tr,
                            align: Alignment.centerLeft,
                          ),
                        ),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),

                      SizedBox(height: Get.height * .03),
                      StreamBuilder(
                        stream: Blocs.sessionBloc.getStream,
                        builder: (c, x) {
                          return animationConfig(
                            widget: GetBuilder(
                              init: controller,
                              id: 'sessionText',
                              builder: (ctx) {
                                return buildButton(
                                  func: () {
                                    controller.composeQuestion();
                                  },
                                  height: Get.height * .055,
                                  text:
                                      'Send ${Blocs.sessionBloc.sessionQuiz.length} Questions',
                                  fill:
                                      (Blocs
                                          .sessionBloc
                                          .sessionQuiz
                                          .isNotEmpty &&
                                      controller
                                          .sessionTitleTextController
                                          .text
                                          .isNotEmpty),
                                );
                              },
                            ),
                            index: 4,
                            isVertical: true,
                          );
                        },
                      ),
                      SizedBox(height: Get.height * .01),
                      animationConfig(
                        widget: _buildSessionNameTextWidget(),
                        index: 4,
                        isVertical: true,
                      ),
                      SizedBox(height: Get.height * .01),

                      Expanded(
                        child: SizedBox.expand(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              children: [
                                SizedBox(height: Get.height * .01),
                                animationConfig(
                                  widget: Padding(
                                    padding: paddingSymmetricH16,
                                    child: buildInfoPart(
                                      text: 'composeInfoText'.tr,
                                      icon: infoIcon,
                                    ),
                                  ),
                                  index: 5,
                                  isVertical: true,
                                ),
                                SizedBox(height: Get.height * .01),
                                animationConfig(
                                  widget: Padding(
                                    padding: paddingSymmetricH10,
                                    child: (controller.categoryList.isNotEmpty)
                                        ? GridView.builder(
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2,
                                                  crossAxisSpacing: 14.0,
                                                  mainAxisSpacing: 14.0,
                                                ),
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount:
                                                controller.categoryList.length,
                                            itemBuilder:
                                                (
                                                  BuildContext context,
                                                  int index,
                                                ) {
                                                  return _buildCategoryItem(
                                                    cat: controller
                                                        .categoryList[index],
                                                    index: index,
                                                  );
                                                },
                                          )
                                        : emptyListWidget(
                                            text: 'There is no category ',
                                          ),
                                  ),
                                  index: 5,
                                  isVertical: true,
                                ),
                                SizedBox(height: Get.height * .15),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(child: apiLoading()),
          ),
        ),
      ),
    );
  }

  Widget _buildSessionNameTextWidget() {
    return Container(
      width: Get.width,
      height: Get.height * .06,
      margin: paddingSymmetricH12,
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
          controller: controller.sessionTitleTextController,
          hint: 'sessionNameText'.tr,
          textStyle: TextStyle(),
          onChange: (text) {
            controller.update(['sessionText']);
          },
          formatter: [],
        ),
      ),
    );
  }

  Widget _buildTopCategory({
    required CategoryModel cat1,
    required CategoryModel cat2,
  }) {
    return SizedBox(
      width: Get.width,
      height: Get.height * .2,
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: InkWell(
              onTap: () {
                controller.goToSingleCategory(cat: cat1);
              },
              child: Container(
                height: double.maxFinite,
                width: double.maxFinite,
                decoration: BoxDecoration(borderRadius: radiusAll8),
                child: Stack(
                  children: [
                    SizedBox.expand(
                      child: ClipRRect(
                        borderRadius: radiusAll8,
                        child: (cat1.image is String)
                            ? CachedNetworkImage(
                                imageUrl:
                                    BaseHttpRequest.baseFileRequestUrl +
                                    cat1.image!,
                                fit: BoxFit.cover,
                                errorWidget: (c, x, f) {
                                  return Center(
                                    child: Image.asset(
                                      'assets/images/logo1.png',
                                      // height: Get.height * .1,
                                      // width: Get.height * .1,
                                    ),
                                  );
                                },
                                placeholder: (context, url) => Lottie.asset(
                                  'assets/anims/imageLoading.json',
                                ),
                              )
                            : Image.asset(catBgImage, fit: BoxFit.cover),
                      ),
                    ),
                    Container(
                      height: double.maxFinite,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: radiusAll8,
                        color: Colors.white60,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: paddingAll8,
                        child: AutoSizeText(
                          cat1.title ?? '',
                          maxLines: 2,
                          maxFontSize: 60.0,
                          minFontSize: 12.0,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: mainTextColor,
                            fontSize: 35.0,
                            fontFamily: 'sfBold',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 16.0),
          Flexible(
            flex: 1,
            child: InkWell(
              onTap: () {
                controller.goToSingleCategory(cat: cat1);
              },
              child: Container(
                height: double.maxFinite,
                width: double.maxFinite,
                decoration: BoxDecoration(borderRadius: radiusAll8),
                child: Stack(
                  children: [
                    SizedBox.expand(
                      child: ClipRRect(
                        borderRadius: radiusAll8,
                        child: (cat2.image is String)
                            ? CachedNetworkImage(
                                imageUrl:
                                    BaseHttpRequest.baseFileRequestUrl +
                                    cat2.image!,
                                fit: BoxFit.cover,
                                errorWidget: (c, x, f) {
                                  return Center(
                                    child: Image.asset(
                                      'assets/images/logo1.png',
                                      // height: Get.height * .1,
                                      // width: Get.height * .1,
                                    ),
                                  );
                                },
                                placeholder: (context, url) => Lottie.asset(
                                  'assets/anims/imageLoading.json',
                                ),
                              )
                            : Image.asset(catBgImage, fit: BoxFit.cover),
                      ),
                    ),
                    Container(
                      height: double.maxFinite,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: radiusAll8,
                        color: Colors.white60,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: paddingAll8,
                        child: AutoSizeText(
                          cat2.title ?? '',
                          maxLines: 2,
                          maxFontSize: 60.0,
                          minFontSize: 12.0,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: mainTextColor,
                            fontSize: 35.0,
                            fontFamily: 'sfBold',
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
    );
  }

  Widget _buildCategoryItem({required CategoryModel cat, required int index}) {
    return InkWell(
      onTap: () {
        controller.goToSingleCategory(cat: cat);
      },
      child: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(borderRadius: radiusAll8),
        child: StreamBuilder(
          stream: Blocs.sessionBloc.getStream,
          builder: (c, x) {
            return Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox.expand(
                  child: ClipRRect(
                    borderRadius: radiusAll8,
                    child: (cat.image is String)
                        ? CachedNetworkImage(
                            imageUrl:
                                '${BaseHttpRequest.baseFileRequestUrl}${cat.image!}',
                            fit: BoxFit.cover,
                            errorWidget: (c, x, f) {
                              return Center(
                                child: Padding(
                                  padding: paddingAll24,
                                  child: ClipRRect(
                                    borderRadius: radiusAll8,
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      // height: Get.height * .1,
                                      // width: Get.height * .1,
                                    ),
                                  ),
                                ),
                              );
                            },
                            placeholder: (context, url) =>
                                Lottie.asset('assets/anims/imageLoading.json'),
                          )
                        : Image.asset(catBgImage, fit: BoxFit.cover),
                  ),
                ),
                Container(
                  height: double.maxFinite,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: radiusAll8,
                    color: Colors.white60,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: paddingAll8,
                    child: AutoSizeText(
                      cat.title ?? '',
                      maxLines: 2,
                      maxFontSize: 60.0,
                      minFontSize: 12.0,
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: mainTextColor,
                        fontSize: 35.0,
                        fontFamily: 'sfBold',
                      ),
                    ),
                  ),
                ),
                if (Blocs.sessionBloc.sessionQuiz.isNotEmpty &&
                    Blocs.sessionBloc.sessionQuiz.any(
                      (e) => e.categoryId == cat.id,
                    ))
                  Positioned(
                    top: -8.0,
                    right: -8.0,
                    child: Container(
                      height: 30.0,
                      width: 30.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: wrongColor,
                        boxShadow: shadow(),
                      ),
                      child: Center(
                        child: Text(
                          Blocs.sessionBloc.sessionQuiz
                              .where((e) => e.categoryId == cat.id)
                              .toList()
                              .length
                              .toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTrashIcon() {
    return StreamBuilder(
      stream: Blocs.sessionBloc.getStream,
      builder: (c, x) {
        if (Blocs.sessionBloc.sessionQuiz.isNotEmpty) {
          return Align(
            alignment: AlignmentGeometry.centerRight,
            child: InkWell(
              onTap: () {
                controller.deleteThisSessionAlert();
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Container(
                margin: paddingAll12,
                height: Get.height * .05,
                width: Get.height * .05,
                decoration: BoxDecoration(
                  color: wrongColor,
                  borderRadius: radiusAll8,
                  boxShadow: shadow(),
                ),
                child: Center(
                  child: SvgPicture.asset(trashIcon, height: 25.0, width: 25.0),
                ),
              ),
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
