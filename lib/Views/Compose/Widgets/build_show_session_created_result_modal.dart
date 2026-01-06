import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Controllers/Compose/compose_controller.dart';
import 'package:bestie/Utils/view_utils.dart';
import 'package:bestie/Utils/widget_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';

class BuildShowSessionCreatedResultModal extends GetView<ComposeController> {
  const BuildShowSessionCreatedResultModal({
    super.key,
    required this.sessionToken,
  });

  final String sessionToken;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      height: Get.height * .6,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      padding: paddingAll12,
      child: SafeArea(
        child: Column(
          children: [
            Lottie.asset(
              successfullyAnim,
              repeat: false,
              height: Get.height * .25,
              width: Get.height * .25,
            ),
            Text(
              'shareSessionDesc'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            SizedBox(height: 12.0),
            Text(
              'sessionToken'.tr,
              style: TextStyle(
                color: Colors.grey.shade900,
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.0),
            SelectableText(
              sessionToken,
              style: TextStyle(fontSize: 34.0, fontFamily: 'sfBold'),
            ),
            SizedBox(height: 16.0),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(
                        text: 'https://link.knwme.app/$sessionToken',
                      ),
                    );
                    closeAllSnackBars();
                    showSuccessSnackBar(body: 'tokenCopy'.tr);
                  },
                  icon: Icon(Icons.copy_all, size: 35.0),
                ),
                SizedBox(width: Get.width * .1),
                IconButton(
                  onPressed: () async {
                    SharePlus.instance.share(
                      ShareParams(text: 'https://link.knwme.app/$sessionToken' ,title: 'sessionToken'.tr),

                    );
                  },
                  icon: Icon(Icons.share_outlined, size: 35.0),
                ),
              ],
            ),
            Spacer(),
            buildButton(
              func: () {
                Get.back();
              },
              text: 'Done',
              fill: true,
              margin: EdgeInsets.zero,
            ),
          ],
        ),
      ),
    );
  }
}
