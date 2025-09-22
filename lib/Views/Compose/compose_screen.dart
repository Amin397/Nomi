import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';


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
              Center(
                child: Container(
                  height: 300.0,
                  width: 300.0,
                  child: ModelViewer(
                    src: 'assets/images/Vase.glb',
                    alt: "A 3D model",
                    ar: true,
                    autoRotate: true,
                    cameraControls: true,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
