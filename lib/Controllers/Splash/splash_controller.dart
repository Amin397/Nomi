import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Auth/device_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/auth_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  RxBool isStart = false.obs;

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {

    print(await StorageUtils.getUserId());
    print(await StorageUtils.getDeviceId());
    Future.delayed(const Duration(seconds: 2), () async {
      isStart(true);
    });

    if (await StorageUtils.getToken() is String) {
      ApiResult? result = await AuthService.getInfo();
      if (result is ApiResult && result.statusCode == 200) {
        Blocs.infoBlock.setDeviceData(
          newDeviceModel: DeviceModel.fromJson(result.body!),
        );

        setFCMToken();

      }
    } else {

      bool canStart = await Blocs.infoBlock.initDevice();
      if(canStart){
        setFCMToken();
      }
    }
  }


  Future<void> setFCMToken()async{

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request Permission
    NotificationSettings settings = await messaging.requestPermission();

    // Get Token
    String? token = await messaging.getToken();


    print('FCM TOKEN : $token');


    ApiResult? result = await AuthService().setFireBaseToken(
      fcmToken: token!,

    );


    await Future.delayed(const Duration(seconds: 2));
    Get.offAllNamed(NameRouts.dashboard);
  }
}
