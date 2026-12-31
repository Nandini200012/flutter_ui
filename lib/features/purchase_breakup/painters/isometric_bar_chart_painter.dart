import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ui/features/purchase_breakup/models/year_breakup_data.dart';
import 'package:flutter_ui/features/purchase_breakup/painters/chart_canvas_helpers.dart';

/// Paints the Y-axis gridlines, base shadow oval, and 3D stacked isometric bars.
class IsometricBarChartPainter extends CustomPainter {
  const IsometricBarChartPainter({
    required this.yLabels,
    required this.data,
    this.textScaler = TextScaler.noScaling,
  });

  final List<String> yLabels;
  final List<YearBreakupData> data;
  final TextScaler textScaler;

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = (size.width / 320).clamp(0.8, 1.45);
    final double labelFontSize = (14.5 * scale).clamp(12.0, 20.0);

    final yPainters = yLabels
        .map((l) => buildChartLabelPainter(l, fontSize: labelFontSize, textScaler: textScaler))
        .toList();
    final double maxLabelWidth = yPainters.fold<double>(
      0,
      (prev, p) => math.max(prev, p.width),
    );

    final double chartLeft = maxLabelWidth + 14 * scale;
    final double chartTop = 10 * scale;
    final double chartRight = size.width;
    final double bottomReserve = labelFontSize + 32 * scale;
    final double chartBottom = math.max(chartTop + 60, size.height - bottomReserve);
    final double chartHeight = chartBottom - chartTop;
    final double chartWidth = math.max(80, chartRight - chartLeft);

    _paintYAxisAndGrid(canvas, yPainters, chartLeft, chartRight, chartTop, chartHeight, scale);
    _paintBaseOval(canvas, chartLeft, chartWidth, chartBottom, chartHeight);
    _paintBars(canvas, size, chartLeft, chartWidth, chartBottom, chartHeight, labelFontSize);
  }

  void _paintYAxisAndGrid(
    Canvas canvas,
    List<TextPainter> yPainters,
    double chartLeft,
    double chartRight,
    double chartTop,
    double chartHeight,
    double scale,
  ) {
    final gridPaint = Paint()
      ..color = const Color(0xFFE5E5EA)
      ..strokeWidth = (1.2 * scale).clamp(1.0, 1.8)
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < yPainters.length; i++) {
      final double y = chartTop + (i / (yPainters.length - 1)) * chartHeight;
      final painter = yPainters[i];
      painter.paint(canvas, Offset(0, y - painter.height / 2));
      drawDashedLine(
        canvas,
        Offset(chartLeft, y),
        Offset(chartRight, y),
        gridPaint,
        dashWidth: 4.5 * scale,
        dashSpace: 5.5 * scale,
      );
    }
  }

  void _paintBaseOval(
    Canvas canvas,
    double chartLeft,
    double chartWidth,
    double chartBottom,
    double chartHeight,
  ) {
    final double ovalHeight = (chartHeight * 0.17).clamp(32.0, 64.0);
    final ovalRect = Rect.fromCenter(
      center: Offset(chartLeft + chartWidth * 0.5, chartBottom + 2),
      width: chartWidth * 0.96,
      height: ovalHeight,
    );
    canvas.drawOval(ovalRect, Paint()..color = const Color(0xFFDFDFE2));
  }

  void _paintBars(
    Canvas canvas,
    Size size,
    double chartLeft,
    double chartWidth,
    double chartBottom,
    double chartHeight,
    double labelFontSize,
  ) {
    final double halfW = (chartWidth / 9.2).clamp(13.0, 34.0);
    final double isoY = halfW * 0.52;
    final double gap = isoY * 1.1;

    for (int i = 0; i < data.length; i++) {
      final item = data[i];
      final double cx = chartLeft + chartWidth * ((i + 0.55) / (data.length + 0.1));
      final double h1 = item.bottomFraction * chartHeight;
      final double h2 = item.middleFraction * chartHeight;
      final double h3 = item.topFraction * chartHeight;

      final double base1 = chartBottom + 6;
      final double base2 = base1 - h1 - gap;
      final double base3 = base2 - h2 - gap;

      final segments = [
        (base1, h1, PurchaseBreakupDefaults.bottomPalette),
        (base2, h2, PurchaseBreakupDefaults.middlePalette),
        (base3, h3, PurchaseBreakupDefaults.topPalette),
      ];

      for (final (bottomY, height, palette) in segments) {
        drawIsometricPrism(
          canvas: canvas,
          cx: cx,
          bottomY: bottomY,
          height: height,
          halfW: halfW,
          isoY: isoY,
          palette: palette,
        );
      }

      final yearPainter = buildChartLabelPainter(
        item.year,
        fontSize: labelFontSize,
        textScaler: textScaler,
      );
      yearPainter.paint(
        canvas,
        Offset(cx - yearPainter.width / 2, size.height - yearPainter.height),
      );
    }
  }

  @override
  bool shouldRepaint(covariant IsometricBarChartPainter oldDelegate) =>
      !listEquals(oldDelegate.yLabels, yLabels) ||
      !listEquals(oldDelegate.data, data) ||
      oldDelegate.textScaler != textScaler;
}
