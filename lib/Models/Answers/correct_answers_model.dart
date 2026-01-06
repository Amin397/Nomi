class CorrectAnswersModel {
  String? id;
  String? deviceId;
  String? questionId;
  dynamic quizLinkId;
  int? v;
  DateTime? createdAt;
  String? selectedOption;
  dynamic token;
  DateTime? updatedAt;

  CorrectAnswersModel({
    this.id,
    this.deviceId,
    this.questionId,
    this.quizLinkId,
    this.v,
    this.createdAt,
    this.selectedOption,
    this.token,
    this.updatedAt,
  });

  static List<CorrectAnswersModel> listFromJson(List data) =>
      data.map((e) => CorrectAnswersModel.fromJson(e)).toList();

  factory CorrectAnswersModel.fromJson(Map<String, dynamic> json) =>
      CorrectAnswersModel(
        id: json["_id"],
        deviceId: json["deviceId"],
        questionId: json["questionId"],
        quizLinkId: json["quizLinkId"],
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]).toLocal(),
        selectedOption: json["selectedOption"],
        token: json["token"],
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]).toLocal(),
      );
}
