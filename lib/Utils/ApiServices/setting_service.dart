import 'dart:math';

import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';
import 'package:bestie/Utils/storage_utils.dart';

class SettingService {

  Future<ApiResult?> deleteAccount() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.device,
      webMethod: WebMethods.delete_current_device,
      type: 'get',
      requestKey: 'deleteAccount',
      withToken: true,
    );
  }

  // BaseHttpRequest.instance.cancelRequest('auth_login');

  // final fileResult = await BaseHttpRequest.instance.makeFileHttpRequest(
  // webController: WebController.profile,
  // files: [await MultipartFile.fromFile('path/to/file.jpg', filename: 'avatar.jpg')],
  // );
}
