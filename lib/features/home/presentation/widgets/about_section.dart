import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final isStackLayout = screenWidth < 1024;

    return Container(
      width: double.infinity,
      color: AppTheme.backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 92),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1180),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: isStackLayout
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAboutLede(context, isMobile),
                    const SizedBox(height: 60),
                    _buildSkillWall(context),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _buildAboutLede(context, isMobile),
                    ),
                    const SizedBox(width: 60),
                    Expanded(
                      flex: 5,
                      child: _buildSkillWall(context),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildAboutLede(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Eyebrow
        const Text(
          "ABOUT",
          style: TextStyle(
            fontFamily: 'JetBrains Mono',
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
            letterSpacing: 2.5,
          ),
        ).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 14),

        // Lede
        Text(
          "I'm Burhanuddin — a Flutter developer in Karachi who's built and contributed to 30+ production apps. The four below are what I can show. My particular obsession across all of them is apps that stay fast on mid-range Android phones and patchy networks, because that's the hardware most of the world actually carries.",
          style: TextStyle(
            fontFamily: 'Sora',
            fontWeight: FontWeight.w600,
            fontSize: isMobile ? 21 : 29,
            height: 1.45,
            letterSpacing: -0.5,
            color: AppTheme.textColor,
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
        const SizedBox(height: 22),

        // Subtitle
        const Text(
          "Based in Karachi, working with clients worldwide.",
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
            fontFamily: 'Manrope',
            fontSize: 16.5,
          ),
        ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
        const SizedBox(height: 30),

        // Facts Grid
        Wrap(
          spacing: 44,
          runSpacing: 20,
          children: [
            _buildFactItem("30+", "Apps built career-wide"),
            _buildFactItem("2", "Platforms, one codebase"),
            _buildFactItem("24h", "Email reply time"),
          ],
        ).animate().fadeIn(delay: 450.ms, duration: 600.ms),
      ],
    );
  }

  Widget _buildFactItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Sora',
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontFamily: 'JetBrains Mono',
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondaryColor,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillWall(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSkillBlock("Flutter & Dart", "30+ apps built and contributed to, all from one codebase.", 0),
        const SizedBox(height: 10),
        _buildSkillBlock("State Management", "BLoC for event-heavy flows, Provider for shallow state — chosen per app.", 1),
        const SizedBox(height: 10),
        _buildSkillBlock("UI/UX & Animation", "Animations tuned for mid-range hardware; reduced-motion respected.", 2),
        const SizedBox(height: 10),
        _buildSkillBlock("Platform Channels", "Native Android & iOS when plugins don't cut it.", 3),
        const SizedBox(height: 10),
        _buildSkillBlock("Backend Integration", "Typed Dio + Retrofit layers, Firebase & REST, offline caching.", 4),
        const SizedBox(height: 10),
        _buildSkillBlock("Testing & CI/CD", "Tests on the logic that matters; automated, routine releases.", 5),
      ],
    );
  }

  Widget _buildSkillBlock(String title, String desc, int index) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        border: Border.all(color: AppTheme.borderSecondaryColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            desc,
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontFamily: 'Manrope',
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 100).ms, duration: 500.ms).slideX(begin: 0.05, end: 0);
  }
}
