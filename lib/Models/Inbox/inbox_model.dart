class InboxModel {
  String? quizLinkId;
  String? token;
  String? title;
  List<String>? questionIds;
  List<CorrectAnswer>? correctAnswers;
  int? totalParticipants;
  List<dynamic>? answeredBy;

  InboxModel({
    this.quizLinkId,
    this.token,
    this.title,
    this.questionIds,
    this.correctAnswers,
    this.totalParticipants,
    this.answeredBy,
  });

  static List<InboxModel> listFromJson(List data) =>
      data.map((e) => InboxModel.fromJson(e)).toList();

  factory InboxModel.fromJson(Map<String, dynamic> json) => InboxModel(
    quizLinkId: json["quizLinkId"],
    token: json["token"],
    title: json["title"],
    questionIds: json["questionIds"] == null
        ? []
        : List<String>.from(json["questionIds"]!.map((x) => x)),
    correctAnswers: json["correctAnswers"] == null
        ? []
        : List<CorrectAnswer>.from(
            json["correctAnswers"]!.map((x) => CorrectAnswer.fromJson(x)),
          ),
    totalParticipants: json["totalParticipants"],
    answeredBy: json["answeredBy"] == null
        ? []
        : List<dynamic>.from(json["answeredBy"]!.map((x) => x)),
  );
}

class CorrectAnswer {
  String? questionId;
  dynamic selectedOption;

  CorrectAnswer({this.questionId, this.selectedOption});

  factory CorrectAnswer.fromJson(Map<String, dynamic> json) => CorrectAnswer(
    questionId: json["questionId"],
    selectedOption: json["selectedOption"],
  );
}
