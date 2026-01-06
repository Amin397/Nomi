import 'package:get/get.dart';

class CategoryQuestionsModel {
  String? id;
  String? categoryId;
  String? questionText;
  List<OptionModel>? options;
  DateTime? createdAt;
  DateTime? updatedAt;
  RxBool isExpanded;
  RxBool isAdded;
  int? v;

  CategoryQuestionsModel({
    this.id,
    this.categoryId,
    this.questionText,
    this.options,
    this.createdAt,
    required this.isExpanded,
    required this.isAdded,
    this.updatedAt,
    this.v,
  });

  static List<CategoryQuestionsModel> listFromJson(List data) =>
      data.map((e) => CategoryQuestionsModel.fromJson(e)).toList();

  factory CategoryQuestionsModel.fromJson(Map<String, dynamic> json) =>
      CategoryQuestionsModel(
        id: json["_id"],
        isExpanded: false.obs,
        isAdded: false.obs,
        categoryId: json["categoryId"],
        questionText: json["questionText"],
        options: json["options"] == null
            ? []
            : List<OptionModel>.from(json["options"]!.map((x) => OptionModel.fromJson(x))),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]).toLocal(),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]).toLocal(),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "categoryId": categoryId,
    "questionText": questionText,
    "options": options == null
        ? []
        : List<dynamic>.from(options!.map((x) => x)),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class OptionModel{
  String? option;
  RxBool isCorrect;
  RxBool? isYourAnswer;

  OptionModel({required this.option, required this.isCorrect , this.isYourAnswer});


  factory OptionModel.fromJson(String data) =>
      OptionModel(
        option: data,
        isCorrect: false.obs,
        isYourAnswer: false.obs,
      );
}
