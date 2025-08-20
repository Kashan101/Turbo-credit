import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CornerArcsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xffB9B9B9CC)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final double arcRadius = 50.0;
    final double margin = 15.sp;
    final double extendedLineLength = 50.0;

    final rect = Rect.fromLTWH(
      margin,
      margin,
      size.width - 2 * margin,
      size.height - 2 * margin,
    );

    // Top-left corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.topLeft.translate(arcRadius, arcRadius),
        radius: arcRadius,
      ),
      -3.14,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.topLeft.translate(arcRadius, 0),
      rect.topLeft.translate(arcRadius + extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.topLeft.translate(0, arcRadius),
      rect.topLeft.translate(0, arcRadius + extendedLineLength),
      paint,
    );

    // Top-right corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.topRight.translate(-arcRadius, arcRadius),
        radius: arcRadius,
      ),
      -1.57,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.topRight.translate(-arcRadius, 0),
      rect.topRight.translate(-arcRadius - extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.topRight.translate(0, arcRadius),
      rect.topRight.translate(0, arcRadius + extendedLineLength),
      paint,
    );

    // Bottom-right corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.bottomRight.translate(-arcRadius, -arcRadius),
        radius: arcRadius,
      ),
      0.0,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.bottomRight.translate(-arcRadius, 0),
      rect.bottomRight.translate(-arcRadius - extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.bottomRight.translate(0, -arcRadius),
      rect.bottomRight.translate(0, -arcRadius - extendedLineLength),
      paint,
    );

    // Bottom-left corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.bottomLeft.translate(arcRadius, -arcRadius),
        radius: arcRadius,
      ),
      1.57,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.bottomLeft.translate(arcRadius, 0),
      rect.bottomLeft.translate(arcRadius + extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.bottomLeft.translate(0, -arcRadius),
      rect.bottomLeft.translate(0, -arcRadius - extendedLineLength),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
