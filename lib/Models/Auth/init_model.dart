class InitModel {
  String? message;
  String? deviceId;
  String? token;
  Device? device;

  InitModel({
    this.message,
    this.deviceId,
    this.token,
    this.device,
  });

  factory InitModel.fromJson(Map<String, dynamic> json) => InitModel(
    message: json["message"],
    deviceId: json["deviceId"],
    token: json["token"],
    device: json["device"] == null ? null : Device.fromJson(json["device"]),
  );
}

class Device {
  String? deviceId;
  bool? isSubscribed;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Device({
    this.deviceId,
    this.isSubscribed,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Device.fromJson(Map<String, dynamic> json) => Device(
    deviceId: json["deviceId"],
    isSubscribed: json["isSubscribed"],
    id: json["_id"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]).toLocal(),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]).toLocal(),
    v: json["__v"],
  );
}
