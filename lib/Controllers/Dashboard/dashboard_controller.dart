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
import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;

  bool _isProcessingDeepLink = false;
  final Completer<void> _readyCompleter = Completer<void>();

  @override
  void onInit() {
    super.onInit();
    _setupFirebaseMessaging();
  }

  @override
  void onReady() {
    super.onReady();
    _onDashboardReady();
  }

  /// وقتی داشبورد کاملاً آماده شد
  Future<void> _onDashboardReady() async {
    // صبر کن تا UI رندر بشه
    await Future.delayed(const Duration(milliseconds: 500));

    print('✅ [Dashboard] Dashboard is fully ready');

    // اعلام آماده بودن
    if (!_readyCompleter.isCompleted) {
      _readyCompleter.complete();
    }

    // *** مهم: حالا دیپ لینک رو فعال کن ***
    deepLinkManager.enableDeepLinkProcessing();

    // ثبت callback برای دیپ لینک‌های آینده
    _registerDeepLinkCallback();

    // اگر دیپ لینک pending داریم، پردازش کن
    if (deepLinkManager.hasPendingLink) {
      print('🔗 [Dashboard] Found pending deep link, processing now...');
      await _processPendingDeepLink();
    }
  }

  /// ثبت callback برای دیپ لینک‌های جدید (وقتی اپ باز هست)
  void _registerDeepLinkCallback() {
    deepLinkManager.onDeepLinkReceived = (uri) async {
      print('📥 [Dashboard] Received new deep link: $uri');

      if (!_isProcessingDeepLink) {
        deepLinkManager.consumePendingLink();
        await _handleDeepLink(uri);
      }
    };

    print('✅ [Dashboard] Deep link callback registered');
  }

  /// پردازش دیپ لینک pending
  Future<void> _processPendingDeepLink() async {
    final pendingLink = deepLinkManager.consumePendingLink();

    if (pendingLink != null) {
      print('🔗 [Dashboard] Processing pending deep link: $pendingLink');
      await Future.delayed(const Duration(milliseconds: 300));
      await _handleDeepLink(pendingLink);
    }
  }

  @override
  void onClose() {
    deepLinkManager.onDeepLinkReceived = null;
    super.onClose();
  }

  void _setupFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("🔔 Foreground message: ${message.notification?.body}");
      LocalNotificationService.showNotification(message);
    });
  }

  /// پردازش دیپ لینک
  Future<void> _handleDeepLink(Uri uri) async {
    if (_isProcessingDeepLink) {
      print('⏳ [Dashboard] Already processing, skipping: $uri');
      return;
    }

    _isProcessingDeepLink = true;
    print('🔗 [Dashboard] Processing deep link: $uri');


        showLoadingAlert();

    await Future.delayed(const Duration(seconds: 5));
    try {
      String? code;

      if (uri.host == 'link.knwme.app') {
        code = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : null;
      } else if (uri.scheme == 'knwme') {
        code = uri.pathSegments.isNotEmpty ? uri.pathSegments.last : null;
      }

      if (code != null && code.isNotEmpty) {
        print('✅ [Dashboard] Extracted code: $code');

        ApiResult? result = await InboxService().openSession(token: code);
        Get.back();

        if (result != null && result.statusCode == 200) {
          await Get.toNamed(
            NameRouts.singleSession,
            arguments: {'session': InboxSessionModel.fromJson(result.body!)},
          );
          closeKeyboard();
          _refreshCurrentTab();
        } else {
          showErrorSnackBar(body: 'Invalid session code');
        }
      } else {

        print('⚠️ [Dashboard] No valid code in deep link');
        showErrorSnackBar(body: 'Invalid deep link');
      }
    } catch (e) {
      Get.back();
      print('❌ [Dashboard] Error: $e');
      showErrorSnackBar(body: 'Error processing link');
    } finally {
      Get.back();
      _isProcessingDeepLink = false;
    }
  }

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

  Future<void> waitUntilReady() => _readyCompleter.future;
}
