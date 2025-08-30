import 'package:bestie/Views/Inbox/Widgets/build_delete_confirm_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InboxController extends GetxController {
  Future<bool>? showDeleteConfirmAlert() async {
    return await showDialog(
          context: Get.context!,
          builder: (BuildContext context) => AlertDialog(
            backgroundColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            content: BuildDeleteConfirmWidget(),
          ),
        ) ??
        false;
  }
}
