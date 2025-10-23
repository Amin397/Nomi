import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:get/get.dart';

class InitialScreenBindings implements Bindings {
  @override
  void dependencies() async{
    Get.lazyPut<DashboardController>(() => DashboardController() , fenix: true,);
    Get.lazyPut<InboxController>(() => InboxController(),fenix: true,);
    Get.lazyPut<ComposeController>(() => ComposeController(),fenix: true,);
    Get.lazyPut<PremiumController>(() => PremiumController(),fenix: true,);

  }


  void callControllers(){
    Get.find<DashboardController>();
    Get.find<InboxController>();
    Get.find<ComposeController>();
    Get.find<PremiumController>();
  }



}
