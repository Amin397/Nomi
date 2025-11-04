import 'package:bestie/Controllers/SingleSession/single_session_controller.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';

class ComposeNewQuestionServices {
  final BaseHttpRequest _http = BaseHttpRequest.instance;

  Future<ApiResult?> composeNewQuestion({
    required String categoryId,
    required String title,
    required List<String> options

  }) async {
    return await _http.makeHttpRequest(
      webController: WebController.questions,
      webMethod: WebMethods.device,
      type: 'post',
      body: {
        "categoryId": categoryId,
        "questionText": title,
        "options": options.map((e)=>e).toList(),
      },
      requestKey: 'createNewQuestion',
      withToken: true,
    );
  }
}
