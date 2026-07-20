import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewWorkTap;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onViewWorkTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isStackLayout = screenWidth < 1024;

    return Container(
      width: double.infinity,
      color: AppTheme.backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 96),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1180),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: isStackLayout
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextContent(context),
                    const SizedBox(height: 64),
                    _buildPortraitZone(context, isMobile: true),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _buildTextContent(context),
                    ),
                    const SizedBox(width: 64),
                    Expanded(
                      flex: 5,
                      child: _buildPortraitZone(context, isMobile: false),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Status Row
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryColor,
              ),
            )
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.3, 1.3), curve: Curves.easeInOut)
                .boxShadow(
                  begin: BoxShadow(color: AppTheme.primaryColor.withOpacity(0.1), blurRadius: 0),
                  end: BoxShadow(color: AppTheme.primaryColor.withOpacity(0.35), blurRadius: 8),
                ),
            const SizedBox(width: 10),
            const Text(
              "AVAILABLE FOR NEW PROJECTS",
              style: TextStyle(
                fontFamily: 'JetBrains Mono',
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 30),

        // Main Heading
        Text.rich(
          const TextSpan(
            children: [
              TextSpan(text: "I ship "),
              TextSpan(
                text: "production",
                style: TextStyle(color: AppTheme.primaryColor),
              ),
              TextSpan(text: " "),
              TextSpan(
                text: "Flutter",
                style: TextStyle(color: AppTheme.primaryColor),
              ),
              TextSpan(text: " apps for iOS and Android."),
            ],
          ),
          style: TextStyle(
            fontFamily: 'Sora',
            fontWeight: FontWeight.w800,
            fontSize: screenWidth < 600 ? 36 : (screenWidth < 1200 ? 48 : 64),
            height: 1.1,
            letterSpacing: -1.5,
            color: AppTheme.textColor,
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
        const SizedBox(height: 26),

        // Subtitle
        Text(
          "Burhanuddin Hunain — Flutter developer based in Karachi, working with clients worldwide. 30+ apps built and contributed to — four selected below: community, invoicing, e-commerce, and search.",
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
            fontFamily: 'Manrope',
            fontSize: isMobile ? 16 : 18,
            height: 1.7,
          ),
        ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
        const SizedBox(height: 40),

        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildButton(
              context,
              "View my work",
              isPrimary: true,
              onTap: onViewWorkTap,
            ),
            _buildButton(
              context,
              "Get in touch",
              isPrimary: false,
              onTap: onContactTap,
            ),
          ],
        ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildButton(BuildContext context, String text, {required bool isPrimary, required VoidCallback onTap}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          decoration: BoxDecoration(
            color: isPrimary ? AppTheme.primaryColor : Colors.transparent,
            border: isPrimary ? null : Border.all(color: AppTheme.borderSecondaryColor, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isPrimary ? AppTheme.inkColor : AppTheme.textColor,
              fontFamily: 'Sora',
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPortraitZone(BuildContext context, {required bool isMobile}) {
    final cardWidth = isMobile ? 280.0 : 380.0;
    final cardHeight = cardWidth * 1.15; // Aspect ratio 4 / 4.6

    return Center(
      child: SizedBox(
        width: cardWidth + 48,
        height: cardHeight + 48,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // Portrait Card
            Container(
              width: cardWidth,
              height: cardHeight,
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppTheme.borderSecondaryColor),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.09),
                    blurRadius: 90,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: const Image(
                  image: AssetImage("assets/projects/my_img_stylized.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn(delay: 300.ms, duration: 800.ms),

            // Chip A (Top Right)
            Positioned(
              top: 26,
              right: isMobile ? 8 : -12,
              child: _buildFloatingChip(
                label: "Built",
                valueWidget: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Sora',
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppTheme.textColor,
                    ),
                    children: [
                      TextSpan(
                        text: "30+ ",
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(text: "apps"),
                    ],
                  ),
                ),
                delayMs: 0,
              ),
            ),

            // Chip B (Bottom Left)
            Positioned(
              bottom: 34,
              left: isMobile ? -8 : -12,
              child: _buildFloatingChip(
                label: "Platforms",
                valueWidget: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Sora',
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppTheme.textColor,
                    ),
                    children: [
                      TextSpan(text: "iOS "),
                      TextSpan(
                        text: "& ",
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(text: "Android"),
                    ],
                  ),
                ),
                delayMs: 800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingChip({
    required String label,
    required Widget valueWidget,
    required double delayMs,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xEB131316), // rgba(19, 19, 22, 0.92)
        border: Border.all(color: AppTheme.borderSecondaryColor),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontFamily: 'JetBrains Mono',
              fontSize: 10.5,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 2),
          valueWidget,
        ],
      ),
    )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .slideY(
          begin: 0,
          end: -0.12,
          duration: 2.5.seconds,
          curve: Curves.easeInOut,
          delay: delayMs.ms,
        )
        .fadeIn(delay: 500.ms);
  }
}
