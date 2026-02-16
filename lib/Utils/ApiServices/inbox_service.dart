import 'package:bestie/Controllers/SingleSession/single_session_controller.dart';
import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/API/base_http_request_utils.dart';
import 'package:bestie/Utils/API/web_controllers.dart';
import 'package:bestie/Utils/API/web_methods.dart';

class InboxService {
  final BaseHttpRequest _http = BaseHttpRequest.instance;

  Future<ApiResult?> getAllInbox({required String page , required String perPage}) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      webMethod: WebMethods.inbox,
      type: 'get',
      queryParameters: {'page': page, 'perPage': perPage},
      requestKey: 'getAllInbox',
      withToken: true,
    );
  }

  Future<ApiResult?> getDashboard() async {
    return await _http.makeHttpRequest(
      webController: WebController.dashboard,
      type: 'get',
      requestKey: 'getDashboards',
      withToken: true,
    );
  }

  Future<ApiResult?> getSingleInbox({required String quizToken}) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      webMethod: WebMethods.public,
      pathVariable: quizToken,
      type: 'get',
      requestKey: 'getSingleInbox',
      withToken: true,
    );
  }

  Future<ApiResult?> submitAnswers({
    required String quizToken,
    required String nickName,
    required List<YourAnswers> answers,
  }) async {
    return await _http.makeHttpRequest(
      webController: WebController.answers,
      webMethod: WebMethods.public,
      type: 'post',
      body: {
        'token': quizToken,
        'nickname': nickName,
        'answers': answers
            .map(
              (e) => {'questionId': e.questionId, 'selectedOption': e.answer},
            )
            .toList(),
      },
      withToken: true,
      requestKey: 'submitAnswers',
    );
  }

  Future<ApiResult?> getSingleParticipant({
    required String quizToken,
    required String participantId,
  }) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      type: 'get',
      pathVariable: '$quizToken/participant/$participantId',
      requestKey: 'getSingleParticipant',
      withToken: true,
    );
  }

  Future<ApiResult?> openSession({required String token}) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      webMethod: WebMethods.public,
      type: 'get',
      pathVariable: token.toUpperCase(),
      withToken: true,
      requestKey: 'getSessionByToken',
    );
  }

  Future<ApiResult?> deleteQuizLink({required String token}) async {
    return await _http.makeHttpRequest(
      webController: WebController.quiz_links,
      type: 'delete',
      pathVariable: token,
      requestKey: 'deleteQuizLinks',
      withToken: true,
    );
  }
}
