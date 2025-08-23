import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Dashboard/dashboard_controller.dart';
import 'package:bestie/Views/Dashboard/Widgets/curve_painter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Stack(children: [_buildBottomNavigation(), _buildFAB()]),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: Get.width,
        margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 24.0),
        height: Get.height * .08,

        child: Stack(
          children: [
            CustomPaint(
              size: Size(Get.width, Get.height * .08),
              painter: CurvePainter(), // center of FAB
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 70.0,
        width: 70.0,
        margin: EdgeInsets.only(bottom: 65.0),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: shadow(
            color: accentColor.withOpacity(.2)
          ),
        ),
      ),
    );
  }
}
