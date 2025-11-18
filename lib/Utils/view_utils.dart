import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bestie/Consts/icons_path.dart';
import 'package:bestie/Widgets/loading_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:toastification/toastification.dart';

import '../Consts/colors.dart';
import '../Consts/measures.dart';

Widget myTextField({
  required String hint,
  ValueChanged<String>? onChange,
  required TextEditingController controller,
  required TextStyle textStyle,
  EdgeInsets margin = EdgeInsets.zero,
  EdgeInsets padding = EdgeInsets.zero,
  TextAlign textAlign = TextAlign.left,
  TextInputAction inputAction = TextInputAction.done,
  TextInputType inputType = TextInputType.text,
  required List<TextInputFormatter>? formatter,
}) {
  return TextField(
    controller: controller,
    textAlign: textAlign,
    keyboardType: inputType,
    onChanged: onChange,
    textInputAction: inputAction,
    // textAlignVertical: TextAlignVertical.center, // عمودی وسط
    inputFormatters: formatter,
    decoration: InputDecoration(
      hintText: hint,
      border: InputBorder.none,
      // بدون بردر
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      contentPadding: EdgeInsets.zero, // حذف فاصله اضافی
    ),
    style: textStyle,
  );
}

Gradient buttonGradiant() {
  return LinearGradient(
    colors: [Color(0XFF03A8FF), Color(0XFF039DFE), Color(0XFF005CFB)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.0, 1.0],
  );
}

Widget emptyListWidget({required String text}) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(emptyAnim, height: 80.0),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14.0,
            fontFamily: 'light',
          ),
        ),
      ],
    ),
  );
}

void showSuccessSnackBar({required String body}) {
  closeAllSnackBars();
  closeKeyboard();
  toastification.showCustom(
    context: Get.overlayContext,
    autoCloseDuration: const Duration(seconds: 4),
    alignment: Alignment.topCenter,
    dismissDirection: DismissDirection.horizontal,
    animationDuration: const Duration(milliseconds: 300),
    animationBuilder: (context, animation, alignment, child) {
      return ScaleTransition(
        scale: animation,
        child: FadeTransition(opacity: animation, child: child),
      );
    },
    builder: (context, holder) {
      return Material(
        color: Colors.transparent,
        child: Container(
          width: Get.width,
          height: Get.height * .08,
          padding: paddingAll8,
          margin: paddingSymmetricH12,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: greenColor),
            borderRadius: radiusAll8,
          ),
          child: Row(
            children: [
              Lottie.asset(successAnim, height: 40, width: 40),
              Expanded(
                child: SizedBox.expand(
                  child: Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      body,
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  toastification.dismissAll();
                },
                icon: Icon(Icons.clear, size: 20.0),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showErrorSnakeBarTop({required String body}) async {
  Get.snackbar(
    'متاسفیم...',
    body,
    forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
    backgroundColor: Colors.red.withOpacity(.5),
    snackPosition: SnackPosition.TOP,
    margin: paddingAll6,
    leftBarIndicatorColor: Colors.red.shade800,
    colorText: Colors.white,
    animationDuration: const Duration(milliseconds: 800),
    duration: const Duration(seconds: 4),
    // boxShadows: shadow(),
    // icon: Lottie.asset(
    //   'assets/anims/faild.json',
    // ),
    barBlur: 3.0,
    borderRadius: 10.0,
    isDismissible: true,
    // borderWidth: 1.5,
    // borderColor: Colors.red,
  );
}

void showSuccessSnakeBarTop({required String body}) async {
  Get.snackbar(
    'Thank You ',
    body,
    forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
    backgroundColor: Colors.green.withOpacity(.5),
    snackPosition: SnackPosition.TOP,
    margin: paddingAll6,
    colorText: Colors.black,
    animationDuration: const Duration(milliseconds: 800),
    duration: const Duration(seconds: 4),
    icon: Lottie.asset('assets/anims/success.json'),
    leftBarIndicatorColor: Colors.green.shade800,
    barBlur: 3.0,
    borderRadius: 10.0,
    isDismissible: true,
    // borderWidth: 1.5,
    // borderColor: Colors.green,
  );
}

void showErrorSnackBar({String? body}) {
  closeAllSnackBars();
  closeKeyboard();
  toastification.showCustom(
    context: Get.overlayContext,
    autoCloseDuration: const Duration(seconds: 4),
    alignment: Alignment.topCenter,
    dismissDirection: DismissDirection.horizontal,
    animationDuration: const Duration(milliseconds: 300),
    animationBuilder: (context, animation, alignment, child) {
      return ScaleTransition(
        scale: animation,
        child: FadeTransition(opacity: animation, child: child),
      );
    },
    builder: (context, holder) {
      return Material(
        color: Colors.transparent,
        child: Container(
          width: Get.width,
          height: Get.height * .07,
          padding: paddingAll8,
          margin: paddingSymmetricH16,
          decoration: BoxDecoration(
            color: mainBgColor,
            border: Border.all(color: redColor),
            borderRadius: radiusAll8,
          ),
          child: Row(
            children: [
              Lottie.asset(failedAnim, height: 40, width: 40),
              Expanded(
                child: SizedBox.expand(
                  child: Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      body??'Something went wrong',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  toastification.dismissAll();
                },
                icon: Icon(Icons.clear, size: 20.0),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showLoadingAlert({String? cancelTag}) {
  RxBool isCanCancel = false.obs;

  Timer cancelTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (timer.tick >= 20) {
      isCanCancel(true);
    }
  });

  showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        contentPadding: EdgeInsets.zero,
        content: LoadingAlertWidget(
          isShowCancel: isCanCancel,
          cancelTag: cancelTag,
        ),
      );
    },
  ).then((value) {
    cancelTimer.cancel();
  });
}

String formatMoney(String input) {
  double? value = double.tryParse(input);
  if (value != null) {
    if (value == 0) {
      value = 0;
    }
    return NumberFormat.currency(symbol: '', decimalDigits: 0).format(value);
  } else {
    return "0.0";
  }
}

void closeAllSnackBars() {
  ScaffoldMessenger.of(Get.context!).clearSnackBars();
}

void closeKeyboard() {
  FocusManager.instance.primaryFocus?.unfocus();
}

String formatTime(DateTime dateTime) {
  return '${dateTime.hour.toString().padLeft(2, '0')}:'
      '${dateTime.minute.toString().padLeft(2, '0')}';
}

List<BoxShadow> shadow({
  Offset offset = const Offset(1.0, 1.0),
  Color color = Colors.black12,
}) {
  return [
    BoxShadow(color: color, blurRadius: 5.0, spreadRadius: 2.0, offset: offset),
  ];
}

Widget buildShadow({required bool top}) {
  return Align(
    alignment: (top) ? Alignment.topCenter : Alignment.bottomCenter,
    child: Container(
      width: Get.width,
      height: (top) ? Get.height * .1 : Get.height * .25,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: const [Colors.black, Colors.transparent],
          begin: (top) ? Alignment.topCenter : Alignment.bottomCenter,
          end: (top) ? Alignment.bottomCenter : Alignment.topCenter,
        ),
      ),
    ),
  );
}

class MoneyInputFormatter extends TextInputFormatter {
  static const _english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  static const _persian = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

  String _toPersian(String input) {
    for (int i = 0; i < _english.length; i++) {
      input = input.replaceAll(_english[i], _persian[i]);
    }
    return input;
  }

  String _toEnglish(String input) {
    for (int i = 0; i < _persian.length; i++) {
      input = input.replaceAll(_persian[i], _english[i]);
    }
    return input;
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    String value = _toEnglish(newValue.text);

    String filtered = '';
    int dotCount = 0;
    for (int i = 0; i < value.length; i++) {
      String ch = value[i];
      if (_english.contains(ch)) {
        filtered += ch;
      } else if (ch == '.') {
        dotCount++;
        if (dotCount > 1) {
          continue;
        }
        filtered += ch;
      }
    }

    List<String> parts = filtered.split('.');

    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? parts[1] : '';

    if (integerPart.startsWith('0') && integerPart.length > 1) {
      if (decimalPart.isEmpty) {
        integerPart = integerPart.replaceFirst(RegExp(r'^0+'), '');
        if (integerPart.isEmpty) {
          integerPart = '0';
        }
      }
    }

    // فرمت کردن قسمت صحیح با کاما
    String formattedInteger;
    try {
      formattedInteger = NumberFormat('#,###').format(int.parse(integerPart));
    } catch (e) {
      // اگر خالی یا اشتباه بود، صفر بذار
      formattedInteger = '0';
    }

    // ساخت رشته نهایی
    String result = decimalPart.isNotEmpty
        ? '$formattedInteger.$decimalPart'
        : formattedInteger;

    // تبدیل به فارسی
    result = _toPersian(result);

    return TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: result.length),
    );
  }

  static String getRawNumber(String formattedText) {
    return MoneyInputFormatter()
        ._toEnglish(formattedText)
        .replaceAll(RegExp(r'[^0-9.]'), '');
  }

  /// فرمت عدد به صورت انگلیسی با جداکننده کاما (بدون اعشار)
  String format(String value) {
    String number = value.replaceAll(RegExp(r'[^0-9]'), '');
    final buffer = StringBuffer();
    for (int i = 0; i < number.length; i++) {
      int position = number.length - i;
      buffer.write(number[i]);
      if (position > 1 && position % 3 == 1) {
        buffer.write(',');
      }
    }
    return buffer.toString();
  }

  /// فرمت عدد به صورت فارسی با جداکننده کاما (بدون اعشار)
  String formatPersian(String value) {
    return format(value).replaceAllMapped(RegExp(r'[0-9]'), (match) {
      const englishToPersian = {
        '0': '۰',
        '1': '۱',
        '2': '۲',
        '3': '۳',
        '4': '۴',
        '5': '۵',
        '6': '۶',
        '7': '۷',
        '8': '۸',
        '9': '۹',
      };
      return englishToPersian[match.group(0)!]!;
    });
  }
}

class PersianNumberFormatter extends TextInputFormatter {
  static const _persianDigits = [
    '۰',
    '۱',
    '۲',
    '۳',
    '۴',
    '۵',
    '۶',
    '۷',
    '۸',
    '۹',
  ];

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final newText = newValue.text.replaceAllMapped(RegExp(r'\d'), (match) {
      final digit = int.parse(match.group(0)!);
      return _persianDigits[digit];
    });

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
