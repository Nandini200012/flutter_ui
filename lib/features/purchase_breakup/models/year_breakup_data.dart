import 'package:flutter/material.dart';

/// Data model for a single year's stacked 3D bar segments.
class YearBreakupData {
  const YearBreakupData({
    required this.year,
    required this.bottomFraction,
    required this.middleFraction,
    required this.topFraction,
  });

  final String year;
  final double bottomFraction;
  final double middleFraction;
  final double topFraction;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is YearBreakupData &&
          year == other.year &&
          bottomFraction == other.bottomFraction &&
          middleFraction == other.middleFraction &&
          topFraction == other.topFraction;

  @override
  int get hashCode => Object.hash(year, bottomFraction, middleFraction, topFraction);
}

/// Color palette for the three visible faces of an isometric prism.
class IsometricSegmentPalette {
  const IsometricSegmentPalette({
    required this.top,
    required this.left,
    required this.right,
  });

  final Color top;
  final Color left;
  final Color right;
}

/// Static configuration and sample data for the purchase breakup chart.
abstract final class PurchaseBreakupDefaults {
  static const List<String> yLabels = ['50M', '10M', '5M', '1M', '1L'];

  static const List<YearBreakupData> items = [
    YearBreakupData(
      year: '2018',
      bottomFraction: 0.23,
      middleFraction: 0.17,
      topFraction: 0.19,
    ),
    YearBreakupData(
      year: '2019',
      bottomFraction: 0.28,
      middleFraction: 0.17,
      topFraction: 0.28,
    ),
    YearBreakupData(
      year: '2020',
      bottomFraction: 0.34,
      middleFraction: 0.18,
      topFraction: 0.33,
    ),
  ];

  static const bottomPalette = IsometricSegmentPalette(
    top: Color(0xFF8C97EC),
    left: Color(0xFF5F69B8),
    right: Color(0xFF727CCA),
  );

  static const middlePalette = IsometricSegmentPalette(
    top: Color(0xFFA864CE),
    left: Color(0xFF7A32A3),
    right: Color(0xFF8E43B8),
  );

  static const topPalette = IsometricSegmentPalette(
    top: Color(0xFFD2F0FB),
    left: Color(0xFFBCE4F5),
    right: Color(0xFFA6D9EE),
  );
}
