import 'package:bestie/Models/Question/category_questions_model.dart';

class SingleParticipantModel {
  String? quizLinkId;
  String? token;
  String? title;
  String? participantDeviceId;
  int? totalQuestions;
  int? correctCount;
  List<Question>? questions;

  SingleParticipantModel({
    this.quizLinkId,
    this.token,
    this.title,
    this.participantDeviceId,
    this.totalQuestions,
    this.correctCount,
    this.questions,
  });

  factory SingleParticipantModel.fromJson(Map<String, dynamic> json) => SingleParticipantModel(
    quizLinkId: json["quizLinkId"],
    token: json["token"],
    title: json["title"],
    participantDeviceId: json["participantDeviceId"],
    totalQuestions: json["totalQuestions"],
    correctCount: json["correctCount"],
    questions: json["questions"] == null ? [] : List<Question>.from(json["questions"]!.map((x) => Question.fromJson(x))),
  );
}

class Question {
  String? questionId;
  String? selectedOption;
  String? correctAnswer;
  bool? isCorrect;
  QuestionFullInfo? questionFullInfo;

  Question({
    this.questionId,
    this.selectedOption,
    this.correctAnswer,
    this.isCorrect,
    this.questionFullInfo,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
    questionId: json["questionId"],
    selectedOption: json["selectedOption"],
    correctAnswer: json["correctAnswer"],
    isCorrect: json["isCorrect"],
    questionFullInfo: json["questionFullInfo"] == null ? null : QuestionFullInfo.fromJson(json["questionFullInfo"]),
  );

}

class QuestionFullInfo {
  String? id;
  String? categoryId;
  String? questionText;
  List<OptionModel>? options;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  QuestionFullInfo({
    this.id,
    this.categoryId,
    this.questionText,
    this.options,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory QuestionFullInfo.fromJson(Map<String, dynamic> json) => QuestionFullInfo(
    id: json["_id"],
    categoryId: json["categoryId"],
    questionText: json["questionText"],
    options: json["options"] == null ? [] : List<OptionModel>.from(json["options"]!.map((x) => OptionModel.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]).toLocal(),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]).toLocal(),
    v: json["__v"],
  );
}
