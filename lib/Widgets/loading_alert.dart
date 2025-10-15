import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LoadingAlertWidget extends StatelessWidget {
  LoadingAlertWidget({super.key, required this.isShowCancel, this.cancelTag});

  final RxBool isShowCancel;
  String? cancelTag;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Container(
        width: Get.width,
        height: Get.height * .4,
        decoration: BoxDecoration(color: Colors.transparent),
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/anims/loading.json',
                height: Get.height * .2,
                width: Get.height * .2,
              ),
              SizedBox(height: Get.height * .01),
              Text(
                'لطفا منتظر باشید...',
                style: TextStyle(color: Colors.white, fontSize: 16.0),
              ),
              SizedBox(height: Get.height * .03),
              // (isShowCancel.isTrue)
              //     ? buildButton(
              //         func: () {
              //           if (cancelTag is String) {
              //             BaseHttpRequest.instance.cancelRequest(cancelTag!);
              //           }
              //           Get.back();
              //         },
              //         text: 'لغو',
              //         fill: true,
              //         width: Get.width * .5,
              //         height: Get.height * .04,
              //         customColor: redColor,
              //       )
              //     : SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
