import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';

class InboxService {

  final BaseHttpRequest _http = BaseHttpRequest.instance;


  Future<ApiResult?> getAllInbox({required String page}) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      webMethod: WebMethods.inbox,
      type: 'get',
      queryParameters: {'page': page, 'perPage': '6'},
      requestKey: 'getAllInbox',
      withToken: true,
    );
  }
}
