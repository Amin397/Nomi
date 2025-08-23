import 'package:get_storage/get_storage.dart';

class StorageUtils {
   static GetStorage box = GetStorage();

  static Future<void> setToken({required String token}) async {
    await box.write('token', token);
  }

  static Future<dynamic> getToken() async {
    return await box.read('token');
  }

  static Future<void> deleteToken() async {
    await box.remove('token');
  }


   static Future<void> setLangActive({required String lang}) async {
     await box.write('lang', lang);
   }

   static Future<dynamic> getLangActive() async {
     return await box.read('lang');
   }

   static Future<void> deleteLangActive() async {
     await box.remove('lang');
   }



}
