import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;

  late PageController pageController;

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    pageController = PageController(initialPage: currentIndex.value);
  }

  void changePage({required int index}) {
    currentIndex(index);

    switch (index) {
      case 0:
        Get.find<InboxController>().onTabResumed();
        break;
      case 1:
        Get.find<ComposeController>().onTabResumed();
        break;
      case 2:
        Get.find<PremiumController>().onTabResumed();
        break;
    }


  }
}
