import 'package:bestie/Views/Dashboard/dashboard_screen.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:get/get.dart';


class NameRouts{
  static const String splash = '/splash';
  static const String dashboard = '/dashboard';
}

class PageRout {
  static List<GetPage> pages = [
    GetPage(
        name: NameRouts.splash,
        page: () => SplashScreen(),
        transition: Transition.topLevel,
        transitionDuration: const Duration(milliseconds: 500)
    ),
    GetPage(
        name: NameRouts.dashboard,
        page: () => DashboardScreen(),
        transition: Transition.topLevel,
        transitionDuration: const Duration(milliseconds: 500)
    ),
  ];
}