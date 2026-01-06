import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Auth/device_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Models/config_model.dart';
import 'package:bestie/Utils/ApiServices/app_config_service.dart';
import 'package:bestie/Utils/ApiServices/auth_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:bestie/main_common.dart';

class SplashController extends GetxController {
  RxBool isStart = false.obs;
  bool _hasNavigated = false;

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    try {
      print('🚀 [Splash] Init started');

      Future.delayed(const Duration(seconds: 1), () {
        isStart(true);
      });

      final token = await StorageUtils.getToken();
      if (token is String) {
        final ApiResult? result = await AuthService.getInfo();
        if (result != null && result.statusCode == 200) {
          Blocs.infoBlock.setDeviceData(
            newDeviceModel: DeviceModel.fromJson(result.body!),
          );
        }
      } else {
        await Blocs.infoBlock.initDevice();
      }

      await _setupFCMToken();
      await Future.delayed(const Duration(seconds: 3));

      _goToDashboard();
    } catch (e) {
      print('❌ [Splash] Error: $e');
      await Future.delayed(const Duration(seconds: 3));
      _goToDashboard();
    }
  }

  Future<void> _setupFCMToken() async {
    try {
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission();
      final token = await messaging.getToken();
      print('🔔 [Splash] FCM token: $token');
      if (token != null) {
        await AuthService().setFireBaseToken(fcmToken: token);
      }
    } catch (e) {
      print('❌ [Splash] FCM error: $e');
    }
  }

  Future<void> _goToDashboard() async {
    ApiResult? result = await AppConfigService.getAppConfig();

    Blocs.infoBlock.setAppConfig(
      newConfigModel: ConfigModel.fromJson(result!.body!),
    );

    if (_hasNavigated) return;
    _hasNavigated = true;

    Get.offAllNamed(NameRouts.dashboard, arguments: {'fromSplash': true});
  }
}
