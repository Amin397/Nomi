import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class ComposeScreen extends GetView<ComposeController> {
  const ComposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: paddingAll16,
        height: Get.height,
        width: Get.width,
        child: SafeArea(
          top: true,
          child: Column(
            children: [
              animationConfig(
                widget: buildTitle(title: 'compose'.tr),
                index: 2,
                isVertical: false,
                fromLeft: true,
              ),
              animationConfig(
                widget: buildSubTitle(title: 'answerQuestion'.tr),
                index: 3,
                isVertical: false,
                fromLeft: true,
              ),

              SizedBox(height: Get.height * .03),
              animationConfig(
                widget: Container(
                  width: Get.width,
                  height: Get.height * .055,
                  decoration: BoxDecoration(
                    gradient: buttonGradiant(),
                    borderRadius: radiusAll6,
                    // boxShadow: shadow(),
                  ),
                  child: Center(
                    child: AutoSizeText(
                      'composeSendText'.tr,
                      maxLines: 1,
                      maxFontSize: 20.0,
                      minFontSize: 10.0,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                index: 4,
                isVertical: true,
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
                        animationConfig(
                          widget: _buildTopCategory(
                            value1: 'myOwn'.tr,
                            value2: 'someCategory'.tr,
                          ),
                          index: 4,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .01),
                        animationConfig(
                          widget: buildInfoPart(
                            text: 'composeInfoText'.tr,
                            icon: infoIcon,
                          ),
                          index: 5,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .01),
                        animationConfig(
                          widget: _buildTopCategory(value1: 'Cars' , value2: 'Category',),
                          index: 4,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .01),
                        animationConfig(
                          widget: _buildTopCategory(value2: 'Category' , value1: 'Category',),
                          index: 4,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .01),
                        animationConfig(
                          widget: _buildTopCategory(
                            value1: 'Category',
                            value2: 'Category',
                          ),
                          index: 4,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .15),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSessionNameTextWidget() {
    return Container(
      width: Get.width,
      height: Get.height * .06,
      decoration: BoxDecoration(
        borderRadius: radiusAll10,
        boxShadow: [
          // This shadow creates the dark, inset effect.
          BoxShadow(color: accentColor.withOpacity(.3)),
          // This shadow creates a subtle highlight.
          BoxShadow(color: Colors.white, blurRadius: 6, spreadRadius: -1),
        ],
        color: Colors.white10,
      ),
      padding: paddingSymmetricH16,
      child: Align(
        alignment: AlignmentGeometry.centerLeft,
        child: AutoSizeText(
          'sessionNameText'.tr,
          style: TextStyle(color: Colors.blueGrey, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildTopCategory({required String value1,required String value2,}) {
    return SizedBox(
      width: Get.width,
      height: Get.height * .2,
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: InkWell(
              onTap: (){
                controller.goToSingleCategory();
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
                        child: Image.asset(catBgImage, fit: BoxFit.cover),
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
                      alignment: AlignmentGeometry.bottomLeft,
                      child: Padding(
                        padding: paddingAll8,
                        child: AutoSizeText(
                          value1,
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
              onTap: (){
                controller.goToSingleCategory();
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
                        child: Image.asset(catBgImage, fit: BoxFit.cover),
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
                      alignment: AlignmentGeometry.bottomLeft,
                      child: Padding(
                        padding: paddingAll8,
                        child: AutoSizeText(
                          value2,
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
}
