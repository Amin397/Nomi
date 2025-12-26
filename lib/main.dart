import 'package:app_links/app_links.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Services/notification_service.dart';
import 'package:bestie/Translations/app_translations.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:toastification/toastification.dart';


final appLinks = AppLinks();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("🔔 Background message received: ${message.notification?.title}");
}


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  try {
    await LocalNotificationService.initialize();
  } catch (e) {
    print('Failed to initialize local notifications: $e');
  }

  // Check if app was opened via deep link


  runApp(MyApp());
}

/// Handle incoming deep links
/// Supports: https://link.knwme.app/CODE and knwme://open/CODE




class MyApp extends StatelessWidget {
  MyApp({super.key});

  static const fallback = Locale('en', 'US');
  
  // زبان‌های پشتیبانی شده
  static const List<String> supportedLangs = ['en_US', 'es_ES', 'ar_AR', 'de_DE'];

  @override
  Widget build(BuildContext context) {
    Locale locale = fallback;
    GetStorage box = GetStorage();
    final saved = box.read<String>('lang');
    
    if (saved != null && saved.contains('_')) {
      // چک کن که زبان جزو زبان‌های پشتیبانی شده باشه
      if (supportedLangs.contains(saved)) {
        final parts = saved.split('_');
        locale = Locale(parts[0], parts[1]);
      }
      // اگه زبان پشتیبانی نشده بود، fallback (انگلیسی) استفاده میشه
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: ToastificationWrapper(
        child: GetMaterialApp(
          themeMode: ThemeMode.light,
          debugShowCheckedModeBanner: false,
          getPages: PageRout.pages,
          unknownRoute: GetPage(
            name: NameRouts.splash,
            page: () => SplashScreen(),
          ),
          locale: locale,
          fallbackLocale: fallback,
          supportedLocales: const [
            Locale('en', 'US'),
            Locale('es', 'ES'),
            Locale('ar', 'AR'),
            Locale('de', 'DE'),
          ],
          translations: AppTranslations(),
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: SplashScreen(),
          theme: ThemeData(
            fontFamily: 'SFPro',
            scaffoldBackgroundColor: mainBgColor,
            brightness: Brightness.light,
            useMaterial3: false,
          ),
          initialRoute: NameRouts.splash,
        ),
      ),
    );
  }
}