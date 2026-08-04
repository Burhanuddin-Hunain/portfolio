import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final isStackLayout = screenWidth < 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppTheme.backgroundColor,
        border: Border(
          top: BorderSide(color: AppTheme.borderSecondaryColor, width: 1),
        ),
      ),
      padding: const EdgeInsets.only(top: 36, bottom: 52),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1180),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: isStackLayout
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildFooterText("Designed & built by Burhanuddin Hunain · Karachi, Pakistan", isCentered: true),
                    const SizedBox(height: 12),
                    _buildFooterText("© 2026 Burhanuddin Hunain. All rights reserved.", isCentered: true),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFooterText("Designed & built by Burhanuddin Hunain · Karachi, Pakistan"),
                    _buildFooterText("© 2026 Burhanuddin Hunain. All rights reserved."),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildFooterText(String text, {bool isCentered = false}) {
    return Text(
      text,
      textAlign: isCentered ? TextAlign.center : TextAlign.left,
      style: const TextStyle(
        fontFamily: 'Manrope',
        fontSize: 13.5,
        color: AppTheme.textSecondaryColor,
      ),
    );
  }
}
