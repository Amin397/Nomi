import 'package:get/get.dart';

class QuizDashboardModel {
  String? quizLinkId;
  String? token;
  String? title;
  List<Question>? questions;

  QuizDashboardModel({this.quizLinkId, this.token, this.title, this.questions});

  static List<QuizDashboardModel> listFromJson(List data) =>
      data.map((e) => QuizDashboardModel.fromJson(e)).toList();

  factory QuizDashboardModel.fromJson(Map<String, dynamic> json) =>
      QuizDashboardModel(
        quizLinkId: json["quizLinkId"],
        token: json["token"],
        title: json["title"],
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x)),
              ),
      );
}

class Question {
  String? questionId;
  int? totalCorrect;
  int? totalParticipants;
  String? title;
  int? percentage;
  RxDouble? fChartWidth;
  RxDouble? sChartWidth;

  Question({
    this.questionId,
    this.sChartWidth,
    this.totalCorrect,
    this.fChartWidth,
    this.title,
    this.totalParticipants,
    this.percentage,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
    questionId: json["questionId"],
    fChartWidth: 0.0.obs,
    sChartWidth: 0.0.obs,
    totalCorrect: json["totalCorrect"],
    title: json['questionDetail']['text'],
    totalParticipants: json["totalParticipants"],
    percentage: json["percentage"],
  );
}
