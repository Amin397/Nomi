import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:bestie/Views/Compose/compose_screen.dart';
import 'package:bestie/Views/Dashboard/Widgets/build_bottom_navigation_widget.dart';
import 'package:bestie/Views/Inbox/inbox_screen.dart';
import 'package:bestie/Views/Premume/premume_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Stack(
          children: [
            _buildContentPageView(),
            if (!isKeyboardOpen)
              animationConfig(
                widget: BuildBottomNavigationWidget(),
                index: 8,
                isVertical: true,
              ),
            if (!isKeyboardOpen)
              animationConfig(widget: _buildFAB(), index: 9, isVertical: true),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Obx(() {
        return GestureDetector(
          onTap: () {
            controller.changePage(index: 1);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 60.0,
            width: 60.0,
            margin: EdgeInsets.only(bottom: 60.0),
            decoration: BoxDecoration(
              color: Colors.white,
              gradient: (controller.currentIndex.value != 1)
                  ? null
                  : LinearGradient(
                      colors: [
                        Color(0XFF03A8FF),
                        Color(0XFF039DFE),
                        Color(0XFF005CFB),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.0, 1.0],
                    ),
              shape: BoxShape.circle,
              boxShadow: shadow(color: accentColor.withOpacity(.2)),
            ),
            child: Center(
              child: Icon(
                Icons.add,
                color: (controller.currentIndex.value != 1)
                    ? Colors.grey
                    : Colors.white,
                size: 30.0,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildContentPageView() {
    return Obx(() {
      switch (controller.currentIndex.value) {
        case 0:
          return const InboxScreen();
        case 1:
          return const ComposeScreen();
        default:
          return const PremiumScreen();
      }
    });
  }
}
