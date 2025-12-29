import 'dart:async';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Models/Inbox/inbox_session_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Services/notification_service.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/main_common.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;

  late PageController pageController;

  bool _isInitialized = false;
  bool _isProcessingDeepLink = false;

  // Completer برای منتظر موندن تا داشبورد کاملاً آماده بشه
  final Completer<void> _readyCompleter = Completer<void>();

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex.value);
    _initialize();
  }

  /// متد اصلی initialization
  Future<void> _initialize() async {
    // ۱. تنظیم Firebase Messaging
    _setupFirebaseMessaging();

    // ۲. ثبت callback برای دریافت دیپ‌لینک‌ها
    _registerDeepLinkCallback();
  }

  @override
  void onReady() {
    super.onReady();
    _onDashboardReady();
  }

  /// وقتی داشبورد کاملاً آماده و رندر شد
  Future<void> _onDashboardReady() async {
    // یه فریم صبر کن تا UI کاملاً آماده بشه
    await Future.delayed(const Duration(milliseconds: 100));

    _isInitialized = true;

    // اعلام آماده بودن به بقیه قسمت‌ها
    if (!_readyCompleter.isCompleted) {
      _readyCompleter.complete();
    }

    print('✅ Dashboard is fully ready');

    // مهم: اگر دیپ‌لینک pending داریم (مثلاً initial link در cold start)، پردازش کن
    if (deepLinkManager.hasPendingLink) {
      await _processPendingDeepLink();
    }
  }

  /// ثبت callback برای دریافت دیپ‌لینک از DeepLinkManager
  void _registerDeepLinkCallback() {
    deepLinkManager.onDeepLinkReceived = (uri) async {
      print('📥 [Dashboard] Received deep link from manager: $uri');

      // اگر داشبورد آماده است، مستقیم پردازش کن
      if (_isInitialized && !_isProcessingDeepLink) {
        // consume کن تا دوباره پردازش نشه
        deepLinkManager.consumePendingLink();
        await _handleDeepLink(uri);
      } else {
        print(
          '📥 [Dashboard] Not fully ready yet, link already saved as pending',
        );
        // DeepLinkManager خودش ذخیره کرده، بعداً در _onDashboardReady پردازش می‌شه
      }
    };

    print('✅ [Dashboard] Deep link callback registered');
  }

  /// پردازش pending deep link (مثلاً initial link)
  Future<void> _processPendingDeepLink() async {
    final pendingLink = deepLinkManager.consumePendingLink();

    if (pendingLink != null) {
      print('📥 [Dashboard] Processing pending deep link: $pendingLink');

      // کمی صبر کن تا همه controllerها و UI آماده بشن
      await Future.delayed(const Duration(milliseconds: 300));

      await _handleDeepLink(pendingLink);
    }
  }

  @override
  void onClose() {
    // پاک کردن callback
    deepLinkManager.onDeepLinkReceived = null;
    pageController.dispose();
    super.onClose();
  }

  void _setupFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("🔔 Foreground message received: ${message.notification?.body}");
      LocalNotificationService.showNotification(message);
    });
  }

  /// پردازش اصلی دیپ‌لینک
  Future<void> _handleDeepLink(Uri uri) async {
    if (_isProcessingDeepLink) {
      print('⏳ Already processing a deep link, skipping: $uri');
      return;
    }

    _isProcessingDeepLink = true;
    print('🔗 Processing deep link: $uri');

    try {
      String? code;

      // استخراج کد از فرمت‌های مختلف
      if (uri.host == 'link.knwme.app') {
        // https://link.knwme.app/CODE
        code = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : null;
      } else if (uri.scheme == 'knwme') {
        // knwme://open/CODE
        code = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : null;
      }

      if (code != null && code.isNotEmpty) {
        print('✅ Extracted code: $code');

        showLoadingAlert();
        ApiResult? result = await InboxService().openSession(token: code);

        Get.back();
        await Future.delayed(const Duration(milliseconds: 500));
        if (result!.statusCode == 200) {
          await Get.toNamed(
            NameRouts.singleSession,
            arguments: {'session': InboxSessionModel.fromJson(result.body!)},
          );
          closeKeyboard();

          // رفرش تب فعلی
          _refreshCurrentTab();
        } else {
          showErrorSnackBar(body: 'Invalid session code');
        }
      } else {
        print('⚠️ No valid code found in deep link');
        showErrorSnackBar(body: 'Invalid deep link');
      }
    } catch (e) {
      print('❌ Error handling deep link: $e');
      showErrorSnackBar(body: 'Error processing link');
    } finally {
      _isProcessingDeepLink = false;
    }
  }

  /// رفرش تب فعلی بعد از باز کردن سشن
  void _refreshCurrentTab() {
    switch (currentIndex.value) {
      case 0:
        if (Get.isRegistered<InboxController>()) {
          Get.find<InboxController>().onTabResumed();
        }
        break;
      case 1:
        if (Get.isRegistered<ComposeController>()) {
          Get.find<ComposeController>().onTabResumed();
        }
        break;
      case 2:
        if (Get.isRegistered<PremiumController>()) {
          Get.find<PremiumController>().onTabResumed();
        }
        break;
    }
  }

  void changePage({required int index}) {
    currentIndex.value = index;
    pageController.jumpToPage(index);

    // فراخوانی onTabResumed برای تب جدید
    switch (index) {
      case 0:
        if (Get.isRegistered<InboxController>()) {
          Get.find<InboxController>().onTabResumed();
        }
        break;
      case 1:
        if (Get.isRegistered<ComposeController>()) {
          Get.find<ComposeController>().onTabResumed();
        }
        break;
      case 2:
        if (Get.isRegistered<PremiumController>()) {
          Get.find<PremiumController>().onTabResumed();
        }
        break;
    }
  }

  /// برای استفاده خارجی (اگر جایی نیاز شد منتظر آماده شدن داشبورد بمونه)
  Future<void> waitUntilReady() => _readyCompleter.future;
}
