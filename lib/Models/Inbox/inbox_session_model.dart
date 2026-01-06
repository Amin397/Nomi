import 'package:bestie/Models/Question/category_questions_model.dart';
import 'package:get/get.dart';

class InboxSessionModel {
  String? deviceId;
  String? token;
  String? title;
  List<String>? questionIds;
  List<QuestionFullInfo>? questionFullInfo;

  InboxSessionModel({
    this.deviceId,
    this.token,
    this.title,
    this.questionIds,
    this.questionFullInfo,
  });

  factory InboxSessionModel.fromJson(Map<String, dynamic> json) => InboxSessionModel(
    deviceId: json["deviceId"],
    token: json["token"],
    title: json["title"],
    questionIds: json["questionIds"] == null ? [] : List<String>.from(json["questionIds"]!.map((x) => x)),
    questionFullInfo: json["questionFullInfo"] == null ? [] : List<QuestionFullInfo>.from(json["questionFullInfo"]!.map((x) => QuestionFullInfo.fromJson(x))),
  );
}

class QuestionFullInfo {
  QuestionFullInfoDoc? questionFullInfoDoc;
  String? correctAnswer;

  QuestionFullInfo({
    this.questionFullInfoDoc,
    this.correctAnswer,
  });

  factory QuestionFullInfo.fromJson(Map<String, dynamic> json) => QuestionFullInfo(
    questionFullInfoDoc: json["questionFullInfoDoc"] == null ? null : QuestionFullInfoDoc.fromJson(json["questionFullInfoDoc"]),
    correctAnswer: json["correctAnswer"],
  );
}

class QuestionFullInfoDoc {
  String? id;
  String? categoryId;
  String? questionText;
  List<OptionModel>? options;
  DateTime? createdAt;
  RxBool? isExpanded;
  DateTime? updatedAt;
  int? v;

  QuestionFullInfoDoc({
    this.id,
    this.categoryId,
    this.isExpanded,
    this.questionText,
    this.options,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory QuestionFullInfoDoc.fromJson(Map<String, dynamic> json) => QuestionFullInfoDoc(
    id: json["_id"],
    categoryId: json["categoryId"],
    isExpanded: false.obs,
    questionText: json["questionText"],
    options: json["options"] == null ? [] : List<OptionModel>.from(json["options"]!.map((x) => OptionModel.fromJson(x))),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]).toLocal(),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]).toLocal(),
    v: json["__v"],
  );

}
