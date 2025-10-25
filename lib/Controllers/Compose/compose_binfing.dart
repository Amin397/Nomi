import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:get/get.dart';

class ComposeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ComposeService());
    Get.lazyPut(() => ComposeController(Get.find<ComposeService>()));
  }

}