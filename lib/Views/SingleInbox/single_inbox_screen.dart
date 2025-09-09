import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:bestie/Views/SingleInbox/Widgets/build_single_inbox_switcher_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SingleInboxScreen extends StatelessWidget {
  SingleInboxScreen({super.key});

  final SingleInboxController controller = Get.put(SingleInboxController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: Get.width,
        height: Get.height,
        child: SafeArea(
          child: Column(
            children: [
              buildAppBar(
                title: 'Inbox'.tr,
                onTap: () {
                  controller.shareAll();
                },
                actionTitle: 'shareAll'.tr,
                iconWidget: SvgPicture.asset(shareIcon, height: 22.0),
                buttonMargin: EdgeInsets.only(
                  left: Get.width * .1,
                  top: Get.height * .01,
                  bottom: Get.height * .01,
                ),
              ),
              Expanded(
                child: Container(
                  height: double.maxFinite,
                  width: Get.width,
                  padding: paddingAll16,
                  child: Material(
                    child: Column(
                      children: [
                        Hero(
                          tag: 'inboxTitle-${controller.index}',
                          child: Material(
                            type: MaterialType.transparency,
                            child: buildTitle(title: controller.title),
                          ),
                        ),
                        SizedBox(
                          height: Get.height * .01,
                        ),
                        animationConfig(
                          widget: BuildSingleInboxSwitcherWidget(),
                          index: 3,
                          isVertical: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
