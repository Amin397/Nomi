import 'dart:async';
import 'dart:math';

import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Models/Auth/device_model.dart';
import 'package:bestie/Models/Auth/init_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Models/config_model.dart';
import 'package:bestie/Utils/ApiServices/auth_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:get/get.dart';

class InfoBlock {
  final streamController = StreamController.broadcast();

  /// The [getStream] getter would be used to expose our stream to other classes
  Stream get getStream => streamController.stream;

  InitModel? info;
  DeviceModel? deviceModel;
  ConfigModel? configModel;

  void setData({required InitModel model}) {
    info = model;
    sync();
  }

  void setDeviceData({required DeviceModel newDeviceModel}) async{
    await StorageUtils.setDeviceId(deviceId: newDeviceModel.deviceId);
    deviceModel = newDeviceModel;
    sync();
  }

  void setAppConfig({required ConfigModel newConfigModel}) async{
    configModel = newConfigModel;
    sync();
  }

  Future<bool> initDevice() async {
    ApiResult? result = await AuthService.initDevice();
    if (result is ApiResult && result.statusCode == 201) {
      await StorageUtils.setToken(token: result.body!['token']);
      await StorageUtils.setUserId(userId: result.body!['device']['_id']);
      await StorageUtils.setDeviceId(deviceId: result.body!['device']['deviceId']);
      setData(model: InitModel.fromJson(result.body!));
      await Future.delayed(const Duration(seconds: 2));
      return true;
    } else {
      return false;
    }
  }

  Future<bool> updateToken() async {
    ApiResult? result = await AuthService.updateToken();
    if (result is ApiResult && result.statusCode == 201) {
      await StorageUtils.setToken(token: result.body!['token']);
      await StorageUtils.setUserId(userId: result.body!['device']['_id']);
      setData(model: InitModel.fromJson(result.body!));
      await Future.delayed(const Duration(seconds: 2));
      return true;
    } else {
      return false;
    }
  }

  void sync() {
    streamController.sink.add(info);
    streamController.sink.add(deviceModel);
    streamController.sink.add(configModel);
  }

  Future<void> deleteAccount()async {
    info = null;
    deviceModel = null;
    configModel = null;
    sync();
    DashboardController dashboardController = Get.find();
    dashboardController.changePage(index: 1);
    StorageUtils.deleteDeviceId();
    StorageUtils.deleteToken();
    StorageUtils.deleteUserId();
    showSuccessSnackBar(body: 'deleteAccountSuccessText'.tr);
    Get.offAllNamed(NameRouts.splash);

  }
}
