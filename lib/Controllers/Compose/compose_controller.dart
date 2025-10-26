import 'dart:convert';

import 'package:bestie/Models/Category/category_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:get/get.dart';

class ComposeController extends GetxController{
  final ComposeService _composeService;
  ComposeController(this._composeService);

  RxBool isLoaded = false.obs;
  List<CategoryModel> categoryList = [];


  @override
  void onInit() {
    initData();
    super.onInit();
  }


  Future<void> initData()async{
    await getAllCategory();
  }


  Future<void> getAllCategory()async{
    ApiResult? result = await _composeService.getAllCategory();



    if(result is ApiResult && result.statusCode == 200){


      for (var o in result.body!) {
        categoryList.insert(0, CategoryModel.fromJson(o));
      }
      isLoaded(true);
    }
  }

  Future<void> goToSingleCategory({required CategoryModel cat}) async{
    Get.toNamed(NameRouts.singleCategory , arguments: {
      'cat':cat,
    });
  }
  void onTabResumed() {

  }


}