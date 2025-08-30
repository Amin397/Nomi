import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ComposeScreen extends GetView<ComposeController> {
  const ComposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: SafeArea(
          top: true,
          child: Column(
            children: [

            ],
          ),
        ),
      ),
    );
  }
}
