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
              buildAppBar(title: 'Inbox'),
              Expanded(
                child: Container(
                  width: Get.width,
                  height: double.maxFinite,
                  padding: paddingAll12,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(title: 'Settings'),
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .05),
                      _buildItem(title: 'Data protection', index: 3),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'Terms of Use', index: 4),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'Imprint', index: 5),
                      SizedBox(height: Get.height * .01),
                      _buildItem(title: 'Remove Account', index: 6),
                      SizedBox(height: Get.height * .03),

                      Text('App Version 1.0.0 (32)'),

                      Text(
                        'With love from Germany ❤️',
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
    return Container(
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
    );
  }
}
