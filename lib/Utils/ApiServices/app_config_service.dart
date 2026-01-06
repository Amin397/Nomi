import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';

import '../../Models/api_result.dart';

class AppConfigService{



  static Future<ApiResult?> getAppConfig() async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.admin,
      webMethod: WebMethods.app_config,
      type: 'get',
      requestKey: 'getAppConfig',
      withToken: false,
    );
  }

}