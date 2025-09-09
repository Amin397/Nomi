import 'package:bestie/Views/Compose/compose_screen.dart';
import 'package:bestie/Views/Dashboard/dashboard_screen.dart';
import 'package:bestie/Views/Inbox/inbox_screen.dart';
import 'package:bestie/Views/Premume/premume_screen.dart';
import 'package:bestie/Views/SingleInbox/single_inbox_screen.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:get/get.dart';


class NameRouts{
  static const String splash = '/splash';
  static const String dashboard = '/dashboard';
  static const String inbox = '/inbox';
  static const String compose = '/compose';
  static const String premium = '/premium';
  static const String singleInbox = '/singleInbox';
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
    GetPage(
        name: NameRouts.inbox,
        page: () => InboxScreen(),
        transition: Transition.topLevel,
        transitionDuration: const Duration(milliseconds: 500)
    ),
    GetPage(
        name: NameRouts.compose,
        page: () => ComposeScreen(),
        transition: Transition.topLevel,
        transitionDuration: const Duration(milliseconds: 500)
    ),
    GetPage(
        name: NameRouts.premium,
        page: () => PremiumScreen(),
        transition: Transition.topLevel,
        transitionDuration: const Duration(milliseconds: 500)
    ),
    GetPage(
        name: NameRouts.singleInbox,
        page: () => SingleInboxScreen(),
        transition: Transition.rightToLeft,
        transitionDuration: const Duration(milliseconds: 350)
    ),
  ];
}