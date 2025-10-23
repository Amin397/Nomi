class DeviceModel{

  String deviceId;
  bool hasSubscribe;

  DeviceModel({required this.deviceId, required this.hasSubscribe});


  factory DeviceModel.fromJson(Map<String, dynamic> json) => DeviceModel(
    deviceId: json["deviceId"],
    hasSubscribe: json["subscribed"],
  );



}