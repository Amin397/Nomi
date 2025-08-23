
import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'hello': 'Hello',
      'welcome': 'Welcome',
    },
    'es_ES': {
      'hello': '¡Hola!',
      'welcome': '¡Bienvenido!',
    },
    'ar_AR': {
      'hello': 'مرحبا',
      'welcome': 'أهلا بك',
    },
    'de_DE': {
      'hello': 'Hallo',
      'welcome': 'Willkommen',
    },
  };
}