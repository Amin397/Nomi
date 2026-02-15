import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Setting/setting_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});

  final SettingController controller = Get.put(SettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              animationConfig(
                widget: Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.clear),
                  ),
                ),
                index: 3,
                isVertical: false,
                fromLeft: true,
              ),
              Expanded(
                child: Container(
                  width: Get.width,
                  height: double.maxFinite,
                  padding: paddingAll12,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(title: 'settings'.tr),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .05),
                      _buildItem(title: 'dataProtection'.tr, index: 3),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'termsOfUse'.tr, index: 4),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'imprint'.tr, index: 5),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'removeAccount'.tr, index: 6),
                      SizedBox(height: Get.height * .03),

                      Text('${'appVersion'.tr} 1.0.0 (32)'),

                      Text(
                        'withLove'.tr,
                        style: TextStyle(fontWeight: FontWeight.bold),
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

  Widget _buildItem({required String title, required int index}) {
    return InkWell(
      onTap: (){

        controller.selectItem(index:index);
      },
      customBorder: RoundedRectangleBorder(
        borderRadius: radiusAll16,
      ),
      child: Container(
        width: Get.width,
        height: Get.height * .06,
        decoration: BoxDecoration(borderRadius: radiusAll10, color: Colors.white),
        padding: paddingSymmetricH12,
        child: Row(
          children: [
            Expanded(
              child: SizedBox.expand(
                child: Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: AutoSizeText(
                    title,
                    maxLines: 1,
                    maxFontSize: 20.0,
                    minFontSize: 10.0,
                    style: TextStyle(
                      color: (index == 6) ? redColor : Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded),
          ],
        ),
      ),
    );
  }
}
