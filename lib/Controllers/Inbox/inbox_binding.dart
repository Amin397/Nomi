import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:get/get.dart';

class InboxBinding extends Bindings {
  @override
  void dependencies() {
    // Use fenix: true to allow recreation if disposed
    if (!Get.isRegistered<InboxService>()) {
      Get.put<InboxService>(InboxService());
    }
    if (!Get.isRegistered<InboxController>()) {
      Get.put<InboxController>(
        InboxController(Get.find<InboxService>()),
      );
    }
  }
}
