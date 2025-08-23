import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Views/Dashboard/Widgets/curve_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BuildBottomNavigationWidget extends GetView<DashboardController> {
  const BuildBottomNavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: Get.width,
        margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 24.0),
        height: Get.height * .08,
        child: Stack(
          children: [
            CustomPaint(
              size: Size(Get.width, Get.height * .08),
              painter: CurvePainter(),
              child: Obx(
                () => Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: (){
                          controller.changePage(index:0);
                        },
                        customBorder: RoundedRectangleBorder(
                          borderRadius: radiusAll36,
                        ),
                        child: SizedBox(
                          height: double.maxFinite,
                          width: double.maxFinite,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                inboxIcon,
                                color: (controller.currentIndex.value == 0)
                                    ? accentColor
                                    : lightTextColor,

                              ),
                              SizedBox(height: 4.0),
                              AutoSizeText(
                                'Inbox'.tr,
                                maxLines: 1,
                                maxFontSize: 18.0,
                                minFontSize: 10.0,
                                style: TextStyle(
                                  color: (controller.currentIndex.value == 0)
                                      ? accentColor
                                      : lightTextColor,
                                  fontSize: (controller.currentIndex.value == 0)
                                      ? 16.0
                                      : 14.0,
                                  fontWeight: (controller.currentIndex.value == 0)
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: Get.width * .3),
                    Flexible(
                      flex: 1,
                      child: InkWell(
                        onTap: (){
                          controller.changePage(index:2);
                        },
                        customBorder: RoundedRectangleBorder(
                          borderRadius: radiusAll36,
                        ),
                        child: SizedBox(
                          height: double.maxFinite,
                          width: double.maxFinite,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                premiumIcon,
                                color: (controller.currentIndex.value == 2)
                                    ? accentColor
                                    : lightTextColor,
                              ),
                              SizedBox(height: 4.0),
                              AutoSizeText(
                                'Premium'.tr,
                                maxLines: 1,
                                maxFontSize: 18.0,
                                minFontSize: 10.0,
                                style: TextStyle(
                                  color: (controller.currentIndex.value == 2)
                                      ? accentColor
                                      : lightTextColor,
                                  fontSize: (controller.currentIndex.value == 2)
                                      ? 16.0
                                      : 14.0,
                                  fontWeight: (controller.currentIndex.value == 2)
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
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
    );
  }
}
