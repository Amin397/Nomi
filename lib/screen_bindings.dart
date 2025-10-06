import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Inbox/inbox_controller.dart';
import 'package:bestie/Controllers/Splash/splash_controller.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:get/get.dart';

class InitialScreenBindings implements Bindings {
  @override
  void dependencies() async{
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<InboxController>(() => InboxController());
    Get.lazyPut<ComposeController>(() => ComposeController());
    // Get.lazyPut<MoltenGoldController>(
    //   () => MoltenGoldController(),
    //   fenix: true,
    // );
    // Get.lazyPut<HistoryController>(() => HistoryController(), fenix: true);
    // Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    // Get.lazyPut<EWalletController>(() => EWalletController(), fenix: true);

    Get.find<SplashController>();
    Get.find<DashboardController>();
    Get.find<InboxController>();
    Get.find<ComposeController>();

    if (await StorageUtils.getToken() is String) {

    }
  }
}
