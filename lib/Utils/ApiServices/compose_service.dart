import 'package:bestie/Models/Question/category_questions_model.dart';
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

  static Future<ApiResult?> getQuestions({required String catId}) async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.questions,
      webMethod: WebMethods.category,
      pathVariable: catId,
      type: 'get',
      requestKey: 'getCategoryQuestions',
      withToken: false,
    );
  }

  static Future<ApiResult?> changeCorrectAnswer({
    required CategoryQuestionsModel questionModel,
    required String answer,
  }) async {
    return await BaseHttpRequest.instance.makeHttpRequest(
      webController: WebController.quiz_links,
      type: 'post',
      body: {
        "categoryId": questionModel.categoryId!,
        "questionIds": [questionModel.id],
        "correctAnswers": {questionModel.id: answer},
      },
      requestKey: 'getCategoryQuestions',
      withToken: true,
    );
  }
}
