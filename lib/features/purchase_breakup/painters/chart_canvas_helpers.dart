import 'package:flutter/material.dart';
import 'package:flutter_ui/features/purchase_breakup/models/year_breakup_data.dart';

/// Builds a [TextPainter] laid out with the chart's responsive axis label style.
TextPainter buildChartLabelPainter(
  String text, {
  double fontSize = 15,
  TextScaler textScaler = TextScaler.noScaling,
}) {
  return TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(
        fontFamily: 'Roboto',
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF222228),
      ),
    ),
    textDirection: TextDirection.ltr,
    textScaler: textScaler,
  )..layout();
}

/// Draws a horizontal dashed line between [start] and [end].
void drawDashedLine(
  Canvas canvas,
  Offset start,
  Offset end,
  Paint paint, {
  double dashWidth = 4.5,
  double dashSpace = 5.5,
}) {
  double x = start.dx;
  while (x < end.dx) {
    final double nextX = (x + dashWidth).clamp(start.dx, end.dx);
    canvas.drawLine(Offset(x, start.dy), Offset(nextX, start.dy), paint);
    x += dashWidth + dashSpace;
  }
}

/// Draws a 3D isometric rectangular prism with left, right, and top faces.
void drawIsometricPrism({
  required Canvas canvas,
  required double cx,
  required double bottomY,
  required double height,
  required double halfW,
  required double isoY,
  required IsometricSegmentPalette palette,
}) {
  final double topY = bottomY - height;

  final leftPath = Path()
    ..moveTo(cx - halfW, bottomY - isoY)
    ..lineTo(cx, bottomY)
    ..lineTo(cx, topY)
    ..lineTo(cx - halfW, topY - isoY)
    ..close();
  canvas.drawPath(leftPath, Paint()..color = palette.left);

  final rightPath = Path()
    ..moveTo(cx, bottomY)
    ..lineTo(cx + halfW, bottomY - isoY)
    ..lineTo(cx + halfW, topY - isoY)
    ..lineTo(cx, topY)
    ..close();
  canvas.drawPath(rightPath, Paint()..color = palette.right);

  final topPath = Path()
    ..moveTo(cx, topY)
    ..lineTo(cx - halfW, topY - isoY)
    ..lineTo(cx, topY - 2 * isoY)
    ..lineTo(cx + halfW, topY - isoY)
    ..close();
  canvas.drawPath(topPath, Paint()..color = palette.top);
}
