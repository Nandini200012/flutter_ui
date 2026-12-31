import 'package:flutter/material.dart';
import 'package:flutter_ui/features/purchase_breakup/widgets/purchase_breakup_card.dart';

/// Responsive home screen adapting card sizing for mobile and tablet viewports.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F5),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isTablet = constraints.maxWidth >= 600;
            final double maxCardWidth = isTablet
                ? (constraints.maxWidth * 0.72).clamp(480.0, 680.0)
                : 440.0;
            final EdgeInsets padding = EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 16,
              vertical: isTablet ? 32 : 20,
            );

            return Center(
              child: SingleChildScrollView(
                padding: padding,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxCardWidth),
                  child: const PurchaseBreakupCard(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
