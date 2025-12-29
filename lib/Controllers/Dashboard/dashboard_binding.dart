import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/ApiServices/inbox_service.dart';
import 'package:bestie/Utils/ApiServices/premium_service.dart';
import 'package:get/get.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    // Services - permanent so they don't get disposed
    Get.put<InboxService>(InboxService(), permanent: true);
    Get.put<ComposeService>(ComposeService(), permanent: true);
    Get.put<PremiumService>(PremiumService(), permanent: true);

    // Controllers - permanent for dashboard tabs
    Get.put<DashboardController>(DashboardController(), permanent: true);
    Get.put<InboxController>(
      InboxController(Get.find<InboxService>()),
      permanent: true,
    );
    Get.put<ComposeController>(
      ComposeController(Get.find<ComposeService>()),
      permanent: true,
    );
    Get.put<PremiumController>(
      PremiumController(Get.find<PremiumService>()),
      permanent: true,
    );
  }
}

