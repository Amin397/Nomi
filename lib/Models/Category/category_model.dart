class CategoryModel {
  String? id;
  String? title;
  String? image;
  String? createdBy;
  bool? isUserCreated;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  CategoryModel({
    this.id,
    this.title,
    this.createdBy,
    this.image,
    this.isUserCreated,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  static List<CategoryModel> listFromJson(List data) =>data.map((e)=>CategoryModel.fromJson(e)).toList();

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json["_id"],
    title: json["title"],
    image: json["imageUrl"],
    createdBy: json["createdBy"],
    isUserCreated: json["isUserCreated"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]).toLocal(),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]).toLocal(),
    v: json["__v"],
  );
}
