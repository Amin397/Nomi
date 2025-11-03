import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleInbox/single_inbox_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:bestie/Views/SingleInbox/Widgets/build_inbox_analytics_widget.dart';
import 'package:bestie/Views/SingleInbox/Widgets/build_inbox_answers_widget.dart';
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
                    color: Colors.transparent,
                    child: Column(
                      children: [
                        Hero(
                          tag: 'inboxTitle-${controller.index}',
                          child: Material(
                            type: MaterialType.transparency,
                            child: buildTitle(title: controller.inbox.title??''),
                          ),
                        ),
                        SizedBox(height: Get.height * .01),
                        animationConfig(
                          widget: BuildSingleInboxSwitcherWidget(),
                          index: 3,
                          isVertical: true,
                        ),
                        SizedBox(height: Get.height * .02),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Obx(
                            () => AutoSizeText(
                                (controller.isAnswer.isTrue)
                                    ? 'currentAnswer'.tr
                                    : 'currentAnalytics'.tr,
                              maxLines: 1,
                              maxFontSize: 20.0,
                              minFontSize: 10.0,
                              style: TextStyle(
                                fontFamily: 'sfBold',
                                fontSize: 14.0,
                              ),

                            ),
                          ),
                        ),
                        SizedBox(height: Get.height * .02),
                        Expanded(
                          child: SizedBox.expand(child: _buildPageView()),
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

  Widget? _buildPageView() {
    return Obx(
      () => AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: (controller.isAnswer.isTrue)
            ? BuildInboxAnswersWidget()
            : BuildInboxAnalyticsWidget(),
      ),
    );
  }
}
