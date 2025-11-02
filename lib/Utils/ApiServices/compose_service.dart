import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';
import 'package:get/get.dart';

class ComposeService {


  final BaseHttpRequest _http = BaseHttpRequest.instance;




  Future<ApiResult?> getAllCategory() async {
    return await _http.makeHttpRequest(
      webController: WebController.categories,
      type: 'get',
      requestKey: 'getAllCategory',
      withToken: false,
    );
  }

  Future<ApiResult?> getQuestions({required String catId}) async {
    return await _http.makeHttpRequest(
      webController: WebController.questions,
      webMethod: WebMethods.category,
      pathVariable: catId,
      type: 'get',
      requestKey: 'getCategoryQuestions',
      withToken: false,
    );
  }

  Future<ApiResult?> getCorrectAnswers() async {
    return await _http.makeHttpRequest(
      webController: WebController.answers,
      webMethod: WebMethods.device,
      type: 'get',
      requestKey: 'getCorrectAnswers',
      withToken: false,
    );
  }

  Future<ApiResult?> getQuizLinks() async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      webMethod: WebMethods.device,
      pathVariable: 'me',
      type: 'get',
      requestKey: 'getQuestionsLinks',
      withToken: true,
    );
  }

  Future<ApiResult?> changeCorrectAnswer({
    required CategoryQuestionsModel questionModel,
    required String answer,
  }) async {
    return await _http.makeHttpRequest(
      webController: WebController.answers,
      webMethod: WebMethods.device,

      type: 'post',
      body: {
        "answers": [
          {
            'questionId':questionModel.id,
            'selectedOption':answer,
          }
        ],
      },
      requestKey: 'changeCorrectAnswer',
      withToken: true,
    );
  }

  Future<ApiResult?> composeSession({
    required String sessionTitle,
  }) async {
    final Map<String, String> correctAnswers = {};

    for (var q in Blocs.sessionBloc.sessionQuiz) {
      final selected = q.options?.firstWhereOrNull((o) => o.isCorrect.value);
      if (selected != null && q.id != null && selected.option != null) {
        correctAnswers[q.id!] = selected.option!;
      }
    }

    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      type: 'post',
      body: {
        "title": sessionTitle,
        'questionIds':Blocs.sessionBloc.sessionQuiz.map((e)=>e.id).toList(),
        'correctAnswers':correctAnswers
      },
      requestKey: 'createQuizLink',
      withToken: true,
    );
  }
}
