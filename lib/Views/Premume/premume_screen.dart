import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class PremiumScreen extends GetView<PremiumController> {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Center(
          child: Text('developing'.tr),
        ),
      ),
    );
  }
}
