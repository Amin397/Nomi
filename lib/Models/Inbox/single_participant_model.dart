class SingleParticipantModel {
  String? quizLinkId;
  String? token;
  String? title;
  String? participantDeviceId;
  int? totalQuestions;
  int? correctCount;
  List<ParticipantQuestion>? questions;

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
    questions: json["questions"] == null ? [] : List<ParticipantQuestion>.from(json["questions"]!.map((x) => ParticipantQuestion.fromJson(x))),
  );
}

class ParticipantQuestion {
  String? questionId;
  String? selectedOption;
  String? correctAnswer;
  bool? isCorrect;

  ParticipantQuestion({
    this.questionId,
    this.selectedOption,
    this.correctAnswer,
    this.isCorrect,
  });

  factory ParticipantQuestion.fromJson(Map<String, dynamic> json) => ParticipantQuestion(
    questionId: json["questionId"],
    selectedOption: json["selectedOption"],
    correctAnswer: json["correctAnswer"],
    isCorrect: json["isCorrect"],
  );

}
