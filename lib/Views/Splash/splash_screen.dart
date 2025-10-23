
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Controllers/Splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';



class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});


  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: Get.width,
        height: Get.height,
        child: Obx(
              () => Stack(
            children: [
              AnimatedOpacity(
                opacity: (controller.isStart.isTrue) ? 1.0 : 0.0,
                duration: const Duration(seconds: 1),
                child: Container(
                  width: Get.width,
                  height: Get.height,
                  decoration: BoxDecoration(color: accentColor),
                ),
              ),
              Visibility(
                visible: controller.isStart.value,
                child: Center(
                  child: Lottie.asset(
                    loadingAnimation,
                    height: Get.height * .25,
                    width: Get.height * .25,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
