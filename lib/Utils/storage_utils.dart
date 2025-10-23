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




  static Future<void> setUserId({required String userId}) async {
    await box.write('userId', userId);
  }

  static Future<dynamic> getUserId() async {
    return await box.read('userId');
  }

  static Future<void> deleteUserId() async {
    await box.remove('userId');
  }





  static Future<void> setDeviceId({required String deviceId}) async {
    await box.write('deviceId', deviceId);
  }

  static Future<dynamic> getDeviceId() async {
    return await box.read('deviceId');
  }

  static Future<void> deleteDeviceId() async {
    await box.remove('deviceId');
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
