import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BuildSingleInboxSwitcherWidget extends GetView<SingleInboxController> {
  const BuildSingleInboxSwitcherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * .09,
      width: Get.width,
      padding: paddingAll8,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radiusAll12,
      ),
      child: Stack(
        children: [
        ],
      ),
    );
  }
}
