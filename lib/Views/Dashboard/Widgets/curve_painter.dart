import 'package:bestie/Consts/colors.dart';
import 'package:flutter/material.dart';

class CurvePainter extends CustomPainter {
  const CurvePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    // تنظیمات
    const double cornerRadius = 35.0;
    const double fabRadius = 35.0;   // نصف قطر FAB
    const double notchMargin = 50.0;
    const double curveDepth = 45.0;

    final double fabX = size.width / 2;
    final double notchWidth = (fabRadius * 2) + (notchMargin * 2);
    final double notchStartX = fabX - notchWidth / 2;
    final double notchEndX = fabX + notchWidth / 2;

    // مسیر BottomBar
    path.moveTo(cornerRadius, 0);
    path.lineTo(notchStartX, 0);

    // موج چپ
    path.cubicTo(
      notchStartX + 40, 0,
      fabX - fabRadius, curveDepth,
      fabX, curveDepth,
    );

    // موج راست
    path.cubicTo(
      fabX + fabRadius, curveDepth,
      notchEndX - 40, 0,
      notchEndX, 0,
    );

    // بالا راست
    path.lineTo(size.width - cornerRadius, 0);
    path.arcToPoint(
      Offset(size.width, cornerRadius),
      radius: const Radius.circular(cornerRadius),
    );

    // راست پایین
    path.lineTo(size.width, size.height - cornerRadius);
    path.arcToPoint(
      Offset(size.width - cornerRadius, size.height),
      radius: const Radius.circular(cornerRadius),
    );

    // پایین چپ
    path.lineTo(cornerRadius, size.height);
    path.arcToPoint(
      Offset(0, size.height - cornerRadius),
      radius: const Radius.circular(cornerRadius),
    );

    // بالا چپ
    path.lineTo(0, cornerRadius);
    path.arcToPoint(
      const Offset(cornerRadius, 0),
      radius: const Radius.circular(cornerRadius),
    );
    path.close();

    // ---------- کشیدن ----------

    // سایه‌ی رنگی (accentColor)
    final shadowPaint = Paint()
      ..color = accentColor.withOpacity(0.25)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6 );

    canvas.drawPath(path, shadowPaint);

    // بدنه سفید
    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
