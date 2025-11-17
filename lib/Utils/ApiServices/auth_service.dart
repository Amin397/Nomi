import 'dart:math';

import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';
import 'package:bestie/Utils/storage_utils.dart';

class AuthService {
  static Future<ApiResult?> initDevice() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.device,
      webMethod: WebMethods.init,
      type: 'post',
      requestKey: 'initDevice',
      withToken: false,
    );
  }

  static Future<ApiResult?> getInfo() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.device,
      webMethod: WebMethods.me,
      type: 'get',
      requestKey: 'getInfo',
      withToken: true,
    );
  }

  static Future<ApiResult?> updateToken() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.device,
      webMethod: WebMethods.get_token,
      type: 'post',
      body: {"deviceId": await StorageUtils.getDeviceId()},
      requestKey: 'updateToken',
      withToken: false,
    );
  }

  Future<ApiResult?> setFireBaseToken({required String fcmToken}) async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.device,
      type: 'patch',
      body: {
        "firebaseToken": fcmToken,
        'nickname': 'user${Random().nextInt(100000)}',
      },
      requestKey: 'deviceToken',
      withToken: true,
    );
  }

  // BaseHttpRequest.instance.cancelRequest('auth_login');

  // final fileResult = await BaseHttpRequest.instance.makeFileHttpRequest(
  // webController: WebController.profile,
  // files: [await MultipartFile.fromFile('path/to/file.jpg', filename: 'avatar.jpg')],
  // );
}
