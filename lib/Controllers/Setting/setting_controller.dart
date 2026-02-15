import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/setting_service.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Views/Setting/Widgets/build_delete_account_confirm_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController{



  Future<void> showDeleteConfirmAlert() async {
    bool? confirm =  await showDialog(
      context: Get.context!,
      builder: (BuildContext context) => AlertDialog(
        backgroundColor: Colors.transparent,
        contentPadding: EdgeInsets.zero,
        content: BuildDeleteAccountConfirmWidget(),
      ),
    );



    if(confirm is bool){
      showLoadingAlert();


      ApiResult? result = await SettingService().deleteAccount();
      Get.back();
      if(result is ApiResult){
        Blocs.infoBlock.deleteAccount();
      }
    }
  }

  void selectItem({required int index}) {
    switch(index){
      case 6:{
        showDeleteConfirmAlert();
        break;
      }
    }
  }
}