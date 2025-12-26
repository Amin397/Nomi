import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Services/notification_service.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:bestie/main.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;

  late PageController pageController;
  
  // برای جلوگیری از اجرای مجدد deep link
  Uri? _pendingDeepLink;
  bool _isReady = false;

  @override
  void onInit() {
    pageController = PageController(initialPage: currentIndex.value);
    _setupFirebaseMessaging();
    _setupDeepLinkListener();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    // این متد بعد از اینکه ویجت کامل رندر شد اجرا میشه
    _onDashboardReady();
  }

  /// بعد از اینکه داشبورد کامل آماده شد، این متد اجرا میشه
  Future<void> _onDashboardReady() async {
    // یه فریم صبر کن تا مطمئن بشیم همه چیز رندر شده
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // حالا داشبورد آماده‌ست
      _isReady = true;
      print('✅ Dashboard is ready');
      
      // اگه deep link داشتیم، پردازش کن
      if (_pendingDeepLink != null) {


        await Future.delayed(const Duration(seconds: 6));
        await _handleDeepLink(_pendingDeepLink!);
        _pendingDeepLink = null;
      }
    });
  }

  void _setupFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("Foreground message received: ${message.notification?.body}");
      LocalNotificationService.showNotification(message);
    });
  }

  Future<void> _setupDeepLinkListener() async {
    // اول deep link اولیه رو بگیر و ذخیره کن
    final initialLink = await appLinks.getInitialLink();
    if (initialLink != null) {
      _pendingDeepLink = initialLink;
      print('📥 Initial deep link saved: $initialLink');
    }

    // Listen for deep links when app is already running
    appLinks.uriLinkStream.listen((uri) {
      print('📥 Stream deep link received: $uri');
      if (_isReady) {
        _handleDeepLink(uri);
      } else {
        _pendingDeepLink = uri;
      }
    });
  }

  Future<void> _handleDeepLink(Uri uri) async {
    print('🔗 Processing deep link: $uri');

    String? code;

    // Handle https://link.knwme.app/KN27907756
    if (uri.host == 'link.knwme.app') {
      code = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : null;
    }

    if (code != null && code.isNotEmpty) {
      print('✅ Extracted code: $code');

      try {
        ApiResult? result = await InboxService().openSession(
          token: code,
        );

        if (result is ApiResult && result.statusCode == 200) {
          await Get.toNamed(
            NameRouts.singleSession,
            arguments: {'session': InboxSessionModel.fromJson(result.body!)},
          );
          closeKeyboard();
        } else {
          showErrorSnackBar();
        }
      } catch (e) {
        print('Error handling deep link: $e');
        showErrorSnackBar();
      }
    }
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
