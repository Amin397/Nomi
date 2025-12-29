import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Utils/ApiServices/premium_service.dart';
import 'package:get/get.dart';

class PremiumBinding extends Bindings {
  @override
  void dependencies() {
    // Use fenix: true to allow recreation if disposed
    if (!Get.isRegistered<PremiumService>()) {
      Get.put<PremiumService>(PremiumService());
    }
    if (!Get.isRegistered<PremiumController>()) {
      Get.put<PremiumController>(
        PremiumController(Get.find<PremiumService>()),
      );
    }
  }
}
