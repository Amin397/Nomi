import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:get/get.dart';

class InboxBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => InboxService());
    Get.lazyPut(() => InboxController(Get.find<InboxService>()));
  }

}