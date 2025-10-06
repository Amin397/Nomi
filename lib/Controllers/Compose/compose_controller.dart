import 'package:bestie/Utils/routs_utils.dart';
import 'package:get/get.dart';

class ComposeController extends GetxController{
  Future<void> goToSingleCategory() async{
    Get.toNamed(NameRouts.singleCategory);
  }


}