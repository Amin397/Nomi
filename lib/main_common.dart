import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Services/notification_service.dart';
import 'package:bestie/Translations/app_translations.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:bestie/config/flavor_config.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:toastification/toastification.dart';

final appLinks = AppLinks();

/// Global Deep Link Manager
class DeepLinkManager {
  static final DeepLinkManager _instance = DeepLinkManager._internal();
  factory DeepLinkManager() => _instance;
  DeepLinkManager._internal();

  Uri? _pendingDeepLink;
  StreamSubscription<Uri>? _linkSubscription;
  bool _isListening = false;

  void Function(Uri uri)? onDeepLinkReceived;

  bool get hasPendingLink => _pendingDeepLink != null;

  Uri? consumePendingLink() {
    final link = _pendingDeepLink;
    _pendingDeepLink = null;
    return link;
  }

  Future<void> initialize() async {
    if (_isListening) return;
    _isListening = true;

    // 1. Initial link (cold start)
    try {
      final initialLink = await appLinks.getInitialLink();
      if (initialLink != null) {
        _pendingDeepLink = initialLink;
        print('🔗 [DeepLinkManager] Initial deep link captured: $initialLink');
      }
    } catch (e) {
      print('❌ [DeepLinkManager] Error getting initial link: $e');
    }

    // 2. Listen to incoming links (foreground / from background)
    _linkSubscription = appLinks.uriLinkStream.listen(
          (uri) {
        print('🔗 [DeepLinkManager] Stream deep link received: $uri');
        _pendingDeepLink = uri;

        if (onDeepLinkReceived != null) {
          print('🔗 [DeepLinkManager] Notifying listener');
          onDeepLinkReceived!(uri);
        } else {
          print('🔗 [DeepLinkManager] No listener yet, saved as pending');
        }
      },
      onError: (error) {
        print('❌ [DeepLinkManager] Stream error: $error');
      },
    );

    print('✅ [DeepLinkManager] Initialized and listening');
  }

  void dispose() {
    _linkSubscription?.cancel();
    onDeepLinkReceived = null;
    _isListening = false;
  }
}

final deepLinkManager = DeepLinkManager();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (FlavorConfig.instance.enableLogging) {
    print("🔔 Background message received: ${message.notification?.title}");
  }
}

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  try {
    await LocalNotificationService.initialize();
  } catch (e) {
    if (FlavorConfig.instance.enableLogging) {
      print('Failed to initialize local notifications: $e');
    }
  }

  if (FlavorConfig.instance.enableLogging) {
    print('🚀 App started with flavor: ${FlavorConfig.instance.name}');
    print('📍 Base URL: ${FlavorConfig.instance.baseUrl}');
  }

  // <<<--- خیلی مهم: اینجا initialize کن تا هیچ لینکی از دست نره
  await deepLinkManager.initialize();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  static const fallback = Locale('en', 'US');
  static const List<String> supportedLangs = [
    'en_US',
    'es_ES',
    'ar_AR',
    'de_DE'
  ];

  @override
  Widget build(BuildContext context) {
    Locale locale = fallback;
    GetStorage box = GetStorage();
    final saved = box.read<String>('lang');

    if (saved != null && saved.contains('_') && supportedLangs.contains(saved)) {
      final parts = saved.split('_');
      locale = Locale(parts[0], parts[1]);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: ToastificationWrapper(
        child: GetMaterialApp(
          themeMode: ThemeMode.light,
          debugShowCheckedModeBanner: FlavorConfig.isDev,
          getPages: PageRout.pages,
          unknownRoute: GetPage(
            name: NameRouts.splash,
            page: () => const AppEntryWidget(), // حالا اینجا هم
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
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const AppEntryWidget(), // <<<--- تغییر اصلی: به جای SplashScreen
          theme: ThemeData(
            fontFamily: 'SFPro',
            scaffoldBackgroundColor: mainBgColor,
            brightness: Brightness.light,
            useMaterial3: false,
          ),
        ),
      ),
    );
  }
}

class AppEntryWidget extends StatefulWidget {
  const AppEntryWidget({super.key});

  @override
  State<AppEntryWidget> createState() => _AppEntryWidgetState();
}

class _AppEntryWidgetState extends State<AppEntryWidget> {
  @override
  void initState() {
    super.initState();
    _navigateBasedOnState();
  }

  Future<void> _navigateBasedOnState() async {
    // اگر قبلاً داشبورد باز شده (یعنی اپ از بک‌گراند اومده بالا)
    // مستقیم برو داشبورد بدون نشان دادن اسپلش طولانی
    if (Get.routing.current != NameRouts.splash &&
        Get.currentRoute != '/' &&
        Get.isRegistered<DashboardController>()) {
      Get.offAllNamed(NameRouts.dashboard); // <<<--- نام روت داشبوردت رو اینجا بگذار
      return;
    }

    // در حالت cold start: اسپلش عادی نشون بده
    // اینجا SplashScreen رو نشون می‌دیم (همون انیمیشن زیباتون)
    await Future.delayed(const Duration(seconds: 2)); // مدت زمان اسپلش

    if (mounted) {
      Get.offAllNamed(NameRouts.dashboard); // یا هر روتی که داشبورد هست
    }
  }

  @override
  Widget build(BuildContext context) {
    // فقط در cold start این نشون داده می‌شه
    return SplashScreen();
  }
}