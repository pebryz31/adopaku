import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class AdopakuLogo extends StatelessWidget {
  final double size;
  const AdopakuLogo({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PawLogoPainter(),
      ),
    );
  }
}

class _PawLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Main paw pad
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy + size.height * 0.12),
        width: size.width * 0.62,
        height: size.height * 0.52,
      ),
      paint,
    );

    // Top center toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy - size.height * 0.30),
        width: size.width * 0.22,
        height: size.height * 0.28,
      ),
      paint,
    );

    // Top left toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - size.width * 0.24, cy - size.height * 0.22),
        width: size.width * 0.19,
        height: size.height * 0.25,
      ),
      paint,
    );

    // Top right toe
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + size.width * 0.24, cy - size.height * 0.22),
        width: size.width * 0.19,
        height: size.height * 0.25,
      ),
      paint,
    );

    // House cutout
    final housePaint = Paint()
      ..color = AppColors.background
      ..style = PaintingStyle.fill;

    final houseLeft = cx - size.width * 0.17;
    final houseRight = cx + size.width * 0.17;
    final houseTop = cy + size.height * 0.04;
    final houseBottom = cy + size.height * 0.32;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(houseLeft, houseTop, houseRight, houseBottom),
        const Radius.circular(3),
      ),
      housePaint,
    );

    // Roof
    final roofPath = Path();
    roofPath.moveTo(cx, cy - size.height * 0.08);
    roofPath.lineTo(houseLeft - size.width * 0.04, houseTop + size.height * 0.01);
    roofPath.lineTo(houseRight + size.width * 0.04, houseTop + size.height * 0.01);
    roofPath.close();
    canvas.drawPath(roofPath, housePaint);

    // Door (primary color back)
    final doorPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;
    final doorW = size.width * 0.09;
    final doorH = size.height * 0.14;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx, houseBottom - doorH / 2),
          width: doorW,
          height: doorH,
        ),
        const Radius.circular(3),
      ),
      doorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
