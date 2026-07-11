import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../../../core/utils/url_utils.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      height: size.height,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : size.width * 0.1),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.primaryColor),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              "FlUTTER DEVELOPER",
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontSize: 12,
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideX(begin: -0.2, end: 0, duration: 600.ms),
          const SizedBox(height: 24),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [AppTheme.primaryColor, Colors.white, AppTheme.secondaryColor],
            ).createShader(bounds),
            child: Text(
              AppConstants.name.toUpperCase(),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: isMobile ? 48 : 60,
                    height: 1.0,
                    color: Colors.white,
                  ),
            ),
          )
              .animate()
              .fadeIn(delay: 200.ms, duration: 600.ms)
              .slideX(begin: -0.2, end: 0, duration: 600.ms),
          const SizedBox(height: 16),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                "I build ",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isMobile ? 24 : 40,
                      color: AppTheme.textSecondaryColor,
                    ),
              ),
              DefaultTextStyle(
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: isMobile ? 24 : 40,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w900,
                    ),
                child: AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText('MOBILE APPS'),
                    TypewriterAnimatedText('MODERN UI/UX'),
                  ],
                  repeatForever: true,
                ),
              ),
            ],
          ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
          const SizedBox(height: 48),
          Wrap(
            spacing: 24,
            runSpacing: 16,
            children: [
              _buildAnimatedButton(
                context,
                "HIRE ME",
                true,
                () => UrlUtils.sendEmail(AppConstants.email),
              ),
              _buildAnimatedButton(
                context,
                "PROJECTS",
                false,
                () => UrlUtils.launchUrlString(AppConstants.github),
              ),
            ],
          ).animate().fadeIn(delay: 800.ms),
        ],
      ),
    );
  }

  Widget _buildAnimatedButton(BuildContext context, String text, bool isPrimary, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: isPrimary
            ? [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ]
            : [],
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? AppTheme.primaryColor : Colors.transparent,
          foregroundColor: isPrimary ? Colors.black : AppTheme.textColor,
          side: isPrimary ? null : const BorderSide(color: AppTheme.primaryColor, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero, // Rectangular buttons for a more industrial look
          ),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
      ).animate(onPlay: (controller) => controller.repeat(reverse: true)).shimmer(
            delay: 2.seconds,
            duration: 1.5.seconds,
            color: Colors.black.withOpacity(0.1),
          ),
    );
  }
}
