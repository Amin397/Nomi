import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/colors.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Consts/measures.dart';
import 'package:bestie/Utils/view_utils.dart' show shadow, buttonGradiant;
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

Widget buildTitle({required String title, Alignment? align, Widget? icon}) {
  return SizedBox(
    width: Get.width,
    // height: Get.height * .04,
    child: Align(
      alignment: (align is Alignment) ? align : Alignment.centerRight,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            icon ?? SizedBox(),
            if (icon is Widget) SizedBox(width: Get.width * .02),
            SizedBox(
              width: Get.width,
              child: AutoSizeText(
                title,
                maxLines: 2,
                maxFontSize: 60.0,
                minFontSize: 10.0,
                style: TextStyle(
                  color: mainTextColor,
                  fontSize: 45.0,
                  fontFamily: 'sfBold',
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildSubTitle({
  required String title,
  Alignment? align,
  Widget? icon,
  int? maxLine,
}) {
  return SizedBox(
    width: Get.width,
    child: Align(
      alignment: (align is Alignment) ? align : Alignment.centerRight,
      child: (icon is Widget)
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                icon,
                SizedBox(width: Get.width * .02),
                Text(
                  title,
                  maxLines: maxLine is int ? maxLine : 1,
                  style: TextStyle(color: lightTextColor, fontSize: 16.0),
                ),
              ],
            )
          : AutoSizeText(
              title,
              maxLines: maxLine is int ? maxLine : 1,
              maxFontSize: 20.0,
              minFontSize: 10.0,
              style: TextStyle(color: lightTextColor, fontSize: 16.0),
            ),
    ),
  );
}

Widget buildAppBar({
  required String title,
  Function? onTap,
  String? actionTitle,
  Widget? iconWidget,
  EdgeInsets? buttonMargin,
  Color? boxColor
}) {
  return Container(
    width: Get.width,
    height: Get.height * .065,
    padding: paddingSymmetricH12,
    child: Row(
      children: [
        Flexible(
          flex: 1,
          child: InkWell(
            onTap: () {
              Get.back();
            },
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            child: SizedBox(
              height: double.maxFinite,
              width: double.maxFinite,
              child: Row(
                children: [
                  Icon(Icons.arrow_back, size: 20.0),
                  SizedBox(width: 4.0),
                  Expanded(
                    child: SizedBox(
                      height: double.maxFinite,
                      width: double.maxFinite,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: AutoSizeText(
                          title,
                          maxLines: 1,
                          maxFontSize: 20.0,
                          minFontSize: 10.0,
                          style: TextStyle(
                            color: mainTextColor,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (onTap is Function)
          Flexible(
            flex: 1,
            child: InkWell(
              onTap: (){
                onTap();
              },
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              child: SizedBox(
                width: double.maxFinite,
                height: double.maxFinite,
                child: Container(
                  margin: buttonMargin,
                  decoration: BoxDecoration(
                    gradient: (boxColor is Color)?null:buttonGradiant(),
                    borderRadius: radiusAll6,
                    // boxShadow: shadow(),
                    color: boxColor
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      iconWidget!,
                      SizedBox(width: 8.0),
                      AutoSizeText(
                        actionTitle!,
                        maxLines: 1,
                        maxFontSize: 20.0,
                        minFontSize: 10.0,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget filledTextFormField({
  required TextEditingController controller,
  required String hint,
  required Function(String) onChange,
  TextInputType inputType = TextInputType.text,
  bool obscureText = false,
  bool enabled = true,
  bool autoFocus = false,
  double? width,
  double? height,
  int maxLines = 1,
  int maxLength = 100,
  Widget? prefixIcon,
  Widget? suffixIcon,
  TextStyle? textStyle,
  TextStyle? hintStyle,
  TextDirection? textDirection = TextDirection.ltr,
  TextStyle? errorStyle,
  GestureTapCallback? onTap,
  EdgeInsetsGeometry contentPadding = const EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 12,
  ),
}) {
  return Directionality(
    textDirection: textDirection!,
    child: AnimatedContainer(
      width: width ?? Get.width,
      height: height ?? Get.height * .06,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(boxShadow: shadow(), borderRadius: radiusAll10),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        onChanged: onChange,
        maxLength: maxLength,
        keyboardType: inputType,
        style:
            textStyle ??
            TextStyle(
              fontSize: 15,
              height: 1,
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
        enabled: enabled,
        autofocus: autoFocus,
        maxLines: maxLines,
        onTap: onTap,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              hintStyle ??
              TextStyle(fontSize: 14, color: Colors.grey.withOpacity(0.7)),
          filled: true,
          enabled: enabled,

          fillColor: Get.isDarkMode ? Colors.grey.shade900 : Colors.white,
          errorStyle:
              errorStyle ??
              const TextStyle(color: Colors.redAccent, fontSize: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: radiusAll10,
            borderSide: BorderSide(
              color: accentColor.withOpacity(0.5),
              width: .7,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radiusAll10,
            borderSide: const BorderSide(color: Color(0xFFD8B97A), width: 1.3),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: radiusAll10,
            borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: radiusAll10,
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          counterText: '',
        ),
      ),
    ),
  );
}

Widget buildButton({
  required GestureTapCallback func,
  required String text,
  required bool fill,
  double? width,
  double? height,
  bool? hasShadow,
  EdgeInsets? margin,
  Color? customColor,
  Color? textColor,
}) {
  return InkWell(
    onTap: func,
    customBorder: RoundedRectangleBorder(borderRadius: radiusAll10),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: (width is double) ? width : Get.width,
      height: (height is double) ? height : Get.height * .05,
      margin: (margin is EdgeInsets) ? margin : paddingSymmetricH12,
      decoration: BoxDecoration(
        gradient: (fill)?buttonGradiant():null,
        borderRadius: radiusAll8,
        boxShadow: (hasShadow is bool && hasShadow) ? shadow() : [],
        border: (fill)?null:Border.all(color: accentColor,)
      ),
      child: Center(
        child: AutoSizeText(
          text,
          maxLines: 1,
          maxFontSize: 20.0,
          minFontSize: 10.0,
          style: TextStyle(
            color:(fill)? Colors.white:Colors.grey,
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

Widget buildInfoPart({required String text, String? icon}) {
  return Container(
    margin: paddingSymmetricV8,
    width: Get.width,
    height: Get.height * .065,
    child: Stack(
      children: [
        DottedBorder(
          options: RoundedRectDottedBorderOptions(
            dashPattern: [12, 10],
            color: accentColor,
            strokeWidth: 2,
            radius: Radius.circular(6.0),
            strokeCap: StrokeCap.round,
          ),
          child: Container(
            margin: paddingAll6,
            padding: paddingSymmetricH8,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: paddingSymmetricH8,
                    height: double.maxFinite,
                    width: double.maxFinite,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: AutoSizeText(
                        text,
                        maxLines: 3,
                        maxFontSize: 20.0,
                        minFontSize: 10.0,
                        style: TextStyle(color: accentColor),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: Get.width * .025),
                if (icon is String)
                  SvgPicture.asset(icon, height: 25.0, width: 25.0),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget animationConfig({
  required Widget widget,
  required int index,
  required bool isVertical,
  bool? fromLeft,
}) {
  if (isVertical) {
    return AnimationConfiguration.synchronized(
      child: SlideAnimation(
        duration: Duration(milliseconds: index * 100),
        verticalOffset: 100,
        child: FadeInAnimation(
          duration: Duration(milliseconds: index * 100),
          child: widget,
        ),
      ),
    );
  } else {
    return AnimationConfiguration.synchronized(
      child: SlideAnimation(
        duration: Duration(milliseconds: index * 100),
        horizontalOffset: (fromLeft!) ? -200 : 200,
        child: FadeInAnimation(
          duration: Duration(milliseconds: index * 100),
          child: widget,
        ),
      ),
    );
  }
}

Widget apiLoading({double? height, double? width}) {
  return Center(
    child: Lottie.asset(
      loadingAnimation,
      height: height ?? Get.height * .15,
      width: width ?? Get.height * .15,
    ),
  );
}
