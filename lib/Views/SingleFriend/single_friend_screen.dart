import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/SingleFriend/single_friend_controller.dart';
import 'package:bestie/Models/Inbox/single_participant_model.dart';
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
                title: 'Inbox'.tr,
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
                        widget: buildTitle(
                          title: controller.singleParticipant.title ?? '',
                        ),
                        index: 2,
                        isVertical: true,
                      ),
                      animationConfig(
                        widget: buildSubTitle(
                          title:
                              'See answer details from ${controller.singleParticipant.participantDeviceId}',
                          align: Alignment.centerLeft,
                        ),
                        index: 2,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .02),
                      animationConfig(
                        widget: Align(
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
                        index: 3,
                        isVertical: false,
                        fromLeft: true,
                      ),
                      SizedBox(height: Get.height * .02),
                      Expanded(
                        child: SizedBox.expand(
                          // child: MediaQuery.removePadding(
                          //   context: context,
                          //   removeTop: true,
                          //   child: ListView.separated(
                          //     separatorBuilder:
                          //         (BuildContext context, int index) {
                          //       return Divider();
                          //     },
                          //     physics: const BouncingScrollPhysics(),
                          //     itemCount: controller.singleParticipant.questions!.length,
                          //     itemBuilder: (BuildContext context, int index) {
                          //       return _buildItem(
                          //         index: index,
                          //         question: controller
                          //             .singleParticipant
                          //             .questions![index],
                          //       );
                          //     },
                          //   ),
                          // ),
                        ),
                      ),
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

  // Widget _buildItem({required int index, required ParticipantQuestion question}) {
  //   return Container(
  //     width: Get.width,
  //     margin: EdgeInsets.only(bottom: 8.0),
  //     child: Column(
  //       children: [
  //         Container(
  //           width: Get.width,
  //           padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
  //           decoration: BoxDecoration(
  //             color: lightBgColor,
  //             borderRadius: radiusAll4,
  //           ),
  //           child: Align(
  //             alignment: Alignment.centerLeft,
  //             child: Text(
  //               question.!.questionText ?? '',
  //               textAlign: TextAlign.left,
  //               style: TextStyle(
  //                 color: Colors.black,
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: 20.0,
  //               ),
  //             ),
  //           ),
  //         ),
  //         Container(
  //           decoration: BoxDecoration(
  //             color: lightBgColor,
  //             borderRadius: BorderRadius.vertical(bottom: Radius.circular(6.0)),
  //           ),
  //           child: Padding(
  //             padding: const EdgeInsets.all(8.0),
  //             child: GridView.builder(
  //               shrinkWrap: true,
  //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //                 crossAxisCount: 2,
  //                 childAspectRatio: 1.8,
  //               ),
  //               itemCount: question.questionFullInfoDoc!.options!.length,
  //               physics: const NeverScrollableScrollPhysics(),
  //               itemBuilder: (BuildContext context, int index) {
  //                 OptionModel answer =
  //                 question.questionFullInfoDoc!.options![index];
  //                 return InkWell(
  //                   onTap: () {
  //                     if (question.questionFullInfoDoc!.options!.any(
  //                           (e) => e.isYourAnswer!.isTrue,
  //                     )) {
  //                     } else {
  //                       answer.isYourAnswer!(true);
  //                       controller.answersList.add(
  //                         YourAnswers(
  //                           answer: answer.option!,
  //                           questionId: question.questionFullInfoDoc!.id!,
  //                         ),
  //                       );
  //                     }
  //                   },
  //                   child: Obx(
  //                         () => AnimatedContainer(
  //                       duration: const Duration(milliseconds: 200),
  //                       decoration:
  //                       (answer.isCorrect.isTrue &&
  //                           question.questionFullInfoDoc!.options!.any(
  //                                 (e) => e.isYourAnswer!.isTrue,
  //                           ))
  //                           ? BoxDecoration(
  //                         borderRadius: radiusAll6,
  //                         gradient: buttonGradiant(),
  //                       )
  //                           : BoxDecoration(
  //                         borderRadius: radiusAll6,
  //                         color: Colors.white,
  //                       ),
  //                       margin: paddingAll4,
  //                       child: Stack(
  //                         clipBehavior: Clip.none,
  //                         children: [
  //                           if (answer.isCorrect.isTrue)
  //                             Container(
  //                               height: double.maxFinite,
  //                               width: double.maxFinite,
  //                               decoration: BoxDecoration(
  //                                 color: Colors.white54,
  //                                 borderRadius: radiusAll6,
  //                               ),
  //                             ),
  //                           if (answer.isYourAnswer!.isTrue &&
  //                               question.questionFullInfoDoc!.options!.any(
  //                                     (e) => e.isYourAnswer!.isTrue,
  //                               ))
  //                             animationConfig(
  //                               widget: Align(
  //                                 alignment: AlignmentGeometry.topLeft,
  //                                 child: Container(
  //                                   width: 40.0,
  //                                   height: 40.0,
  //
  //                                   decoration: BoxDecoration(
  //                                     color: Colors.green,
  //                                     shape: BoxShape.circle,
  //                                     boxShadow: shadow(),
  //                                   ),
  //                                   margin: paddingAll4,
  //                                   child: Center(
  //                                     child: Icon(
  //                                       Icons.check,
  //                                       color: Colors.white,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ),
  //                               index: 5,
  //                               isVertical: true,
  //                             ),
  //                           Center(
  //                             child: AutoSizeText(
  //                               answer.option ?? '--',
  //                               maxLines: 2,
  //                               maxFontSize: 20.0,
  //                               minFontSize: 10.0,
  //                               style: TextStyle(
  //                                 color:
  //                                 (answer.isCorrect.isTrue &&
  //                                     question.questionFullInfoDoc!.options!
  //                                         .any(
  //                                           (e) => e.isYourAnswer!.isTrue,
  //                                     ))
  //                                     ? Colors.white
  //                                     : lightTextColor,
  //                                 fontSize: 16.0,
  //                                 fontWeight: FontWeight.normal,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
