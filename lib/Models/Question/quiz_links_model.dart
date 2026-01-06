class QuizSessionModel {
  String? id;
  String? deviceId;
  String? categoryId;
  List<String>? questionIds;
  Map<String, String>? correctAnswers;
  String? token;
  int? totalAnswers;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  QuizSessionModel({
    this.id,
    this.deviceId,
    this.categoryId,
    this.questionIds,
    this.correctAnswers,
    this.token,
    this.totalAnswers,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  static List<QuizSessionModel> listFromJson(List data)=>data.map((e)=>QuizSessionModel.fromJson(e)).toList();

  factory QuizSessionModel.fromJson(Map<String, dynamic> json) {
    return QuizSessionModel(
      id: json['_id'],
      deviceId: json['deviceId'],
      categoryId: json['categoryId'],
      questionIds: json['questionIds'] != null
          ? List<String>.from(json['questionIds'])
          : [],
      correctAnswers: json['correctAnswers'] != null
          ? Map<String, String>.from(json['correctAnswers'])
          : {},
      token: json['token'],
      totalAnswers: json['totalAnswers'],
      createdAt:
      json['createdAt'] != null ? DateTime.parse(json['createdAt']).toLocal() : null,
      updatedAt:
      json['updatedAt'] != null ? DateTime.parse(json['updatedAt']).toLocal() : null,
      v: json['__v'],
    );
  }

}