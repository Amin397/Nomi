import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Translations/app_translations.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Views/Splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'screen_bindings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final fallback = Locale('en', 'US');

  @override
  Widget build(BuildContext context) {
    Locale locale = fallback;
    GetStorage box = GetStorage();
    final saved = box.read<String>('lang');
    if (saved != null) {
      final parts = saved.split('_');
      locale = Locale(parts[0], parts[1]);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: GetMaterialApp(
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        getPages: PageRout.pages,
        initialBinding: InitialScreenBindings(),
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
    );
  }
}
