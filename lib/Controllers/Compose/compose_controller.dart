import 'dart:convert';

import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Models/Category/category_model.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/ApiServices/compose_service.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Views/Compose/Widgets/build_delete_session_confirm_widget.dart';
import 'package:bestie/Views/Compose/Widgets/build_show_session_created_result_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/editable_text.dart';
import 'package:get/get.dart';

class ComposeController extends GetxController {
  final ComposeService _composeService;

  ComposeController(this._composeService);

  RxBool isLoaded = false.obs;
  List<CategoryModel> categoryList = [];

  TextEditingController sessionTitleTextController = TextEditingController();

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  Future<void> initData() async {
    await getAllCategory();
  }

  Future<void> getAllCategory() async {
    ApiResult? result = await _composeService.getAllCategory();

    if (result is ApiResult && result.statusCode == 200) {
      for (var o in result.body!) {
        categoryList.insert(0, CategoryModel.fromJson(o));
      }
      isLoaded(true);
    }
  }

  Future<void> goToSingleCategory({required CategoryModel cat}) async {
    closeKeyboard();
    closeAllSnackBars();
    Get.toNamed(NameRouts.singleCategory, arguments: {'cat': cat});
  }

  void onTabResumed() {}

  Future<void> composeQuestion() async {
    if (sessionTitleTextController.text.isNotEmpty) {
      if (Blocs.sessionBloc.sessionQuiz.isNotEmpty) {
        showLoadingAlert();
        ApiResult? result = await _composeService.composeSession(
          sessionTitle: sessionTitleTextController.text,
        );
        Get.back();
        if (result is ApiResult && result.statusCode == 201) {
          showSuccessSnackBar(
            body:
                'Your Session ${sessionTitleTextController.text} Created Successfully',
          );
          await showModalBottomSheet(
            context: Get.context!,
            backgroundColor: Colors.transparent,
            isScrollControlled: true,
            isDismissible: false,
            builder: (BuildContext context) {
              return BuildShowSessionCreatedResultModal(
                sessionToken: result.body!['token'],
              );
            },
          );
          sessionTitleTextController.clear();
          Blocs.sessionBloc.clearAll();
        } else {
          showErrorSnackBar();
        }
      } else {
        showErrorSnackBar(body: 'composeInfoText'.tr);
      }
    } else {
      showErrorSnackBar(body: 'Please Enter the session name');
    }
  }

  Future<void> deleteThisSessionAlert()async {
    bool canDelete = await showDeleteConfirmAlert();

    if(canDelete){
      Blocs.sessionBloc.deleteAllQuiz();
    }
  }

  Future<bool> showDeleteConfirmAlert() async {
    return await showDialog(
      context: Get.context!,
      builder: (BuildContext context) => AlertDialog(
        backgroundColor: Colors.transparent,
        contentPadding: EdgeInsets.zero,
        content: BuildDeleteSessionConfirmWidget(),
      ),
    ) ??
        false;
  }

}
