class ConfigModel {
  String? id;
  int? v;
  DateTime? createdAt;
  String? currentVersion;
  int? maxQuestionPerQuizLinkWithoutSub;
  int? maxQuizLinkWithoutSub;
  String? minVersion;
  int? subscriptionPrice;
  DateTime? updatedAt;
  String? versionDescription;

  ConfigModel({
    this.id,
    this.v,
    this.createdAt,
    this.currentVersion,
    this.maxQuestionPerQuizLinkWithoutSub,
    this.maxQuizLinkWithoutSub,
    this.minVersion,
    this.subscriptionPrice,
    this.updatedAt,
    this.versionDescription,
  });

  factory ConfigModel.fromJson(Map<String, dynamic> json) => ConfigModel(
    id: json["_id"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]).toLocal(),
    currentVersion: json["currentVersion"],
    maxQuestionPerQuizLinkWithoutSub: json["maxQuestionPerQuizLinkWithoutSub"],
    maxQuizLinkWithoutSub: json["maxQuizLinkWithoutSub"],
    minVersion: json["minVersion"],
    subscriptionPrice: json["subscriptionPrice"],
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]).toLocal(),
    versionDescription: json["versionDescription"],
  );
}
