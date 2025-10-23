

import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';

class ComposeService {

  static Future<ApiResult?> getAllCategory() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.categories,
      type: 'get',
      requestKey: 'getAllCategory',
      withToken: false,
    );
  }
}
