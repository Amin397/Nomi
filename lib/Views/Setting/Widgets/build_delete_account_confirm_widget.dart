import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class BuildDeleteAccountConfirmWidget extends StatelessWidget {
  const BuildDeleteAccountConfirmWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: Colors.white, borderRadius: radiusAll12),
      padding: paddingAll12,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(
            deleteAnim,
            height: Get.height * .1,
            width: Get.height * .1,
          ),
          SizedBox(height: Get.height * .01),
          Text(
            'deleteAccountText'.tr,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.0, color: mainTextColor),
          ),
          SizedBox(
            height: Get.height * .05,
          ),
          SizedBox(
            width: Get.width,
            height: Get.height * .05,
            child: Row(
              children: [
                Flexible(
                  flex: 2,
                  child: InkWell(
                    onTap: (){
                      Get.back();
                    },
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: radiusAll12,
                      ),
                      child: Center(
                        child: AutoSizeText(
                          'cancel'.tr,
                          maxLines: 1,
                          maxFontSize: 20.0,
                          minFontSize: 10.0,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: Get.width * .02),
                Flexible(
                  flex: 3,
                  child: InkWell(
                    onTap: (){
                      Get.back(result: true);
                    },
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      decoration: BoxDecoration(
                        // gradient: buttonGradiant(),
                        boxShadow: shadow(),
                        color: wrongColor,
                        borderRadius: radiusAll12,
                      ),
                      child: Center(
                        child: AutoSizeText(
                          'delete'.tr,
                          style: TextStyle(color: Colors.white, fontSize: 16.0,fontWeight: FontWeight.bold,),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
