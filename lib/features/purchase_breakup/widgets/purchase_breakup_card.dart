import 'package:flutter/material.dart';
import 'package:flutter_ui/features/purchase_breakup/models/year_breakup_data.dart';
import 'package:flutter_ui/features/purchase_breakup/painters/isometric_bar_chart_painter.dart';

/// Responsive card displaying the "Purchase breakup by year" 3D isometric chart.
class PurchaseBreakupCard extends StatelessWidget {
  const PurchaseBreakupCard({
    super.key,
    this.title = 'Purchase breakup by year',
    this.yLabels = PurchaseBreakupDefaults.yLabels,
    this.data = PurchaseBreakupDefaults.items,
  });

  final String title;
  final List<String> yLabels;
  final List<YearBreakupData> data;

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth.isFinite ? constraints.maxWidth : 360;
        final double scale = (width / 360).clamp(0.82, 1.45);
        final double outerRadius = (38 * scale).clamp(28.0, 52.0);
        final double innerRadius = (31 * scale).clamp(22.0, 44.0);
        final double chartHeight = (width * 0.80).clamp(230.0, 430.0);

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F3),
            borderRadius: BorderRadius.circular(outerRadius),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
              BoxShadow(
                color: Color(0xCCFFFFFF),
                blurRadius: 16,
                offset: Offset(-6, -6),
              ),
            ],
          ),
          padding: EdgeInsets.all((9 * scale).clamp(6.0, 14.0)),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(innerRadius),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 12,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            padding: EdgeInsets.fromLTRB(
              24 * scale,
              26 * scale,
              24 * scale,
              22 * scale,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: (21 * scale).clamp(17.0, 30.0),
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF1E1E24),
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                SizedBox(height: 24 * scale),
                Semantics(
                  label: 'Stacked 3D bar chart showing purchase breakup for ${data.map((d) => d.year).join(', ')}',
                  child: SizedBox(
                    height: chartHeight,
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: IsometricBarChartPainter(
                          yLabels: yLabels,
                          data: data,
                          textScaler: textScaler,
                        ),
                        size: Size.infinite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
