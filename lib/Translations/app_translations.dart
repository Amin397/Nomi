
import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'Inbox': 'Inbox',
      'Premium': 'Premium',
    },
    'es_ES': {
      'Inbox': '¡Hola!',
      'Premium': '¡Bienvenido!',
    },
    'ar_AR': {
      'Inbox': 'مرحبا',
      'Premium': 'أهلا بك',
    },
    'de_DE': {
      'Inbox': 'Hallo',
      'Premium': 'Willkommen',
    },
  };
}