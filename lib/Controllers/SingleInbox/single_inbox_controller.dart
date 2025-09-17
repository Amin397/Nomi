import 'package:get/get.dart';

class SingleInboxController extends GetxController{


  RxBool isAnswer = true.obs;
  late int index;
  late String title;

  @override
  void onInit() {
    initData();
    super.onInit();
  }


  Future<void> initData()async{
    index = Get.arguments['index'];
    title = Get.arguments['title'];
  }

  void shareAll() {}

  void switchAnswer() {
    isAnswer(!isAnswer.value);
  }
}