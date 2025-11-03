import 'package:bestie/Controllers/Compose/compose_binfing.dart';
import 'package:bestie/Controllers/Inbox/inbox_binding.dart';
import 'package:bestie/Views/Compose/compose_screen.dart';
import 'package:bestie/Views/CreateOwnQuestion/create_own_question_screen.dart';
import 'package:bestie/Views/Dashboard/dashboard_screen.dart';
import 'package:bestie/Views/Inbox/inbox_screen.dart';
import 'package:bestie/Views/Premume/premume_screen.dart';
import 'package:bestie/Views/Setting/setting_screen.dart';
import 'package:bestie/Views/SingleCategory/single_category_screen.dart';
import 'package:bestie/Views/SingleFriend/single_friend_screen.dart';
import 'package:bestie/Views/SingleInbox/single_inbox_screen.dart';
import 'package:bestie/Views/SingleSession/single_session_screen.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:get/get.dart';


class NameRouts{
  static const String splash = '/splash';
  static const String dashboard = '/dashboard';
  static const String inbox = '/inbox';
  static const String compose = '/compose';
  static const String premium = '/premium';
  static const String singleInbox = '/singleInbox';
  static const String singleFriend = '/singleFriend';
  static const String singleCategory = '/singleCategory';
  static const String createOwnQuestion = '/createOwnQuestion';
  static const String setting = '/setting';
  static const String singleSession = '/singleSession';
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
        binding: InboxBinding(),
        transitionDuration: const Duration(milliseconds: 500)
    ),
    GetPage(
        name: NameRouts.compose,
        page: () => ComposeScreen(),
        transition: Transition.topLevel,
        binding: ComposeBinding(),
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
    GetPage(
        name: NameRouts.singleFriend,
        page: () => SingleFriendScreen(),
        transition: Transition.rightToLeft,
        transitionDuration: const Duration(milliseconds: 350)
    ),
    GetPage(
        name: NameRouts.singleCategory,
        page: () => SingleCategoryScreen(),
        transition: Transition.rightToLeft,
        transitionDuration: const Duration(milliseconds: 350)
    ),
    GetPage(
        name: NameRouts.createOwnQuestion,
        page: () => CreateOwnQuestionScreen(),
        transition: Transition.downToUp,
        transitionDuration: const Duration(milliseconds: 350)
    ),
    GetPage(
        name: NameRouts.setting,
        page: () => SettingScreen(),
        transition: Transition.downToUp,
        transitionDuration: const Duration(milliseconds: 350)
    ),
    GetPage(
        name: NameRouts.singleSession,
        page: () => SingleSessionScreen(),
        transition: Transition.downToUp,
        transitionDuration: const Duration(milliseconds: 350)
    ),
  ];
}