import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:bestie/Consts/colors.dart';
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

final AppLinks appLinks = AppLinks();

/// Deep Link Manager
class DeepLinkManager {
  static final DeepLinkManager _instance = DeepLinkManager._internal();
  factory DeepLinkManager() => _instance;
  DeepLinkManager._internal();

  Uri? _coldStartLink;
  Uri? _pendingLink;
  StreamSubscription<Uri>? _linkSubscription;

  bool _canProcessDeepLinks = false;

  void Function(Uri uri)? onDeepLinkReceived;

  bool get hasPendingLink => _pendingLink != null;

  void enableDeepLinkProcessing() {
    _canProcessDeepLinks = true;
    print('✅ [DeepLinkManager] Processing enabled');
  }

  Uri? consumePendingLink() {
    final link = _pendingLink;
    _pendingLink = null;
    return link;
  }

  Future<void> initialize() async {
    // Cold start
    try {
      final initialLink = await appLinks.getInitialLink();
      if (initialLink != null) {
        _coldStartLink = initialLink;
        print('🔗 [DeepLinkManager] Cold start link: $initialLink');
      }
    } catch (e) {
      print('❌ [DeepLinkManager] Cold start error: $e');
    }

    // Stream for new links (foreground / background)
    _linkSubscription = appLinks.uriLinkStream.listen((uri) async {
      print('🔗 [DeepLinkManager] Stream link: $uri');

      if (_canProcessDeepLinks && onDeepLinkReceived != null) {
        onDeepLinkReceived!(uri);
      } else {
        _pendingLink = uri;
      }
    });
  }

  /// Cold start link processing (call after Dashboard ready)
  Future<void> processColdStartLink() async {
    if (_coldStartLink != null && _canProcessDeepLinks) {
      if (onDeepLinkReceived != null) {
        onDeepLinkReceived!(_coldStartLink!);
      }
      _coldStartLink = null;
    }
  }

  void dispose() {
    _linkSubscription?.cancel();
    onDeepLinkReceived = null;
    _canProcessDeepLinks = false;
  }
}

final deepLinkManager = DeepLinkManager();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (FlavorConfig.instance.enableLogging) {
    print("🔔 Background message: ${message.notification?.title}");
  }
}

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );

  try {
    await LocalNotificationService.initialize();
  } catch (e) {
    if (FlavorConfig.instance.enableLogging) {
      print('❌ Local notification init failed: $e');
    }
  }

  if (FlavorConfig.instance.enableLogging) {
    print('🚀 Flavor: ${FlavorConfig.instance.name}');
    print('🌍 Base URL: ${FlavorConfig.instance.baseUrl}');
  }

  // Initialize deep link manager (capture only)
  await deepLinkManager.initialize();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  static const Locale fallback = Locale('en', 'US');

  static const List<String> supportedLangs = [
    'en_US',
    'es_ES',
    'ar_AR',
    'de_DE',
  ];

  @override
  Widget build(BuildContext context) {
    Locale locale = fallback;
    final box = GetStorage();
    final saved = box.read<String>('lang');

    if (saved != null &&
        saved.contains('_') &&
        supportedLangs.contains(saved)) {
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
          debugShowCheckedModeBanner: FlavorConfig.isDev,
          themeMode: ThemeMode.light,
          initialRoute: NameRouts.splash,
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
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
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
