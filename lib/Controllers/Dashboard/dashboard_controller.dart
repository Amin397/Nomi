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
    update(['changePages']);
  }
}
