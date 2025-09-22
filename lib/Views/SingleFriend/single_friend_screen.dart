import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleFriend/single_friend_controller.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:bestie/Views/SingleInbox/Widgets/build_single_inbox_switcher_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SingleFriendScreen extends StatelessWidget {
  SingleFriendScreen({super.key});

  final SingleFriendController controller = Get.put(SingleFriendController());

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
                title: 'compose'.tr,
                onTap: () {
                  // controller.shareAll();
                },
                actionTitle: 'shareOnlyThis'.tr,
                iconWidget: SvgPicture.asset(shareIcon, height: 22.0),
                buttonMargin: EdgeInsets.only(
                  left: Get.width * .05,
                  top: Get.height * .01,
                  bottom: Get.height * .01,
                ),
              ),
              Expanded(
                child: Container(
                  height: double.maxFinite,
                  width: Get.width,
                  padding: paddingAll16,
                  child: Column(
                    children: [
                      animationConfig(
                        widget: buildTitle(title: 'closeFriend'.tr),
                        index: 2,
                        isVertical: true,
                      ),
                      animationConfig(
                        widget: buildSubTitle(title: 'singleFriendDesc'.tr),
                        index: 2,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .02),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: AutoSizeText(
                          'questions'.tr,
                          maxLines: 1,
                          maxFontSize: 20.0,
                          minFontSize: 10.0,
                          style: TextStyle(
                            fontFamily: 'sfBold',
                            fontSize: 14.0,
                          ),

                        ),
                      ),
                      SizedBox(height: Get.height * .02),
                      _buildInfoPart(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoPart() {
    return Container(
      margin: paddingSymmetricV8,
      width: Get.width,
      height: Get.height * .08,
      child: Stack(
        children: [
          DottedBorder(
            options: RoundedRectDottedBorderOptions(
              dashPattern: [12, 10],
              color: accentColor,
              strokeWidth: 3,
              radius: Radius.circular(6.0),
              strokeCap: StrokeCap.round,
            ),
            child: Container(
              margin: paddingAll6,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: paddingSymmetricH8,
                      height: double.maxFinite,
                      width: double.maxFinite,
                      child: Align(
                        alignment: AlignmentGeometry.centerLeft,
                        child: AutoSizeText(
                          'questionAnswerInfo'.tr,
                          maxLines: 3,
                          maxFontSize: 20.0,
                          minFontSize: 10.0,
                          style: TextStyle(color: Colors.white, fontSize: 15.0),
                        ),
                      ),
                    ),
                  ),
                  SvgPicture.asset(shareBoxIcon, height: 35.0, width: 35.0),
                  SizedBox(width: Get.width * .025),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


}
