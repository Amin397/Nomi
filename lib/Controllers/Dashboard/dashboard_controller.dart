import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Services/notification_service.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;

  late PageController pageController;

  final appLinks = AppLinks(); // AppLinks is singleton

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    pageController = PageController(initialPage: currentIndex.value);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("Foreground message received: ${message.notification?.body}");


      LocalNotificationService.showNotification(message);
    });

    _handleIncomingLinks();
  }

  void _handleIncomingLinks() {
    final sub = appLinks.uriLinkStream.listen((uri) {
      print(uri);
    });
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
