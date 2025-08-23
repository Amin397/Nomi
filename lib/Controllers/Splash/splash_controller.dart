
import 'package:bestie/Utils/routs_utils.dart';
import 'package:get/get.dart';

class SplashController extends GetxController{
  RxBool isStart = false.obs;

  @override
  void onInit() {
    initData();
    super.onInit();
  }


  Future<void> initData()async{
    Future.delayed(const Duration(seconds: 2) , ()async{
      isStart(true);
      await Future.delayed(const Duration(seconds: 2));

      Get.offAllNamed(NameRouts.dashboard);
    });
  }


}