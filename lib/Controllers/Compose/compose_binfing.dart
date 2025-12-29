import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:get/get.dart';

class ComposeBinding extends Bindings {
  @override
  void dependencies() {
    // Use fenix: true to allow recreation if disposed
    if (!Get.isRegistered<ComposeService>()) {
      Get.put<ComposeService>(ComposeService());
    }
    if (!Get.isRegistered<ComposeController>()) {
      Get.put<ComposeController>(
        ComposeController(Get.find<ComposeService>()),
      );
    }
  }
}
