import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Eyebrow
              const Text(
                "WHAT I DO",
                style: TextStyle(
                  fontFamily: 'JetBrains Mono',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryColor,
                  letterSpacing: 2.5,
                ),
              ).animate().fadeIn(duration: 500.ms),
              const SizedBox(height: 14),

              // Title
              Text(
                "Specialized, not scattered.",
                style: TextStyle(
                  fontFamily: 'Sora',
                  fontWeight: FontWeight.w800,
                  fontSize: isMobile ? 28 : 44,
                  height: 1.15,
                  letterSpacing: -1.0,
                  color: AppTheme.textColor,
                ),
              ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
              const SizedBox(height: 16),

              // Subtitle
              const Text(
                "One craft, done properly: Flutter apps that feel native, hold up in production, and stay maintainable after launch.",
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontFamily: 'Manrope',
                  fontSize: 16.5,
                  height: 1.7,
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
              const SizedBox(height: 52),

              // Services List
              isStackLayout
                  ? Column(
                      children: [
                        _buildServiceCard("01", "Flutter App Development", "End-to-end iOS and Android apps from a single Dart codebase — architecture, state management, and release.", 0),
                        const SizedBox(height: 30),
                        _buildServiceCard("02", "UI Engineering & Animation", "Polished, motion-aware interfaces that respect platform conventions and feel effortless in the hand.", 1),
                        const SizedBox(height: 30),
                        _buildServiceCard("03", "Backend Integration", "Firebase, Supabase, and REST/GraphQL — wired in with clean data layers, offline storage, and sane error handling.", 2),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildServiceCard("01", "Flutter App Development", "End-to-end iOS and Android apps from a single Dart codebase — architecture, state management, and release.", 0)),
                        const SizedBox(width: 30),
                        Expanded(child: _buildServiceCard("02", "UI Engineering & Animation", "Polished, motion-aware interfaces that respect platform conventions and feel effortless in the hand.", 1)),
                        const SizedBox(width: 30),
                        Expanded(child: _buildServiceCard("03", "Backend Integration", "Firebase, Supabase, and REST/GraphQL — wired in with clean data layers, offline storage, and sane error handling.", 2)),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceCard(String number, String title, String description, int index) {
    return Container(
      padding: const EdgeInsets.only(left: 30, right: 30, top: 30, bottom: 34),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderSecondaryColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            number,
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontFamily: 'JetBrains Mono',
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textColor,
              fontFamily: 'Sora',
              fontWeight: FontWeight.w600,
              fontSize: 21,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontFamily: 'Manrope',
              fontSize: 15,
              height: 1.7,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 150).ms, duration: 600.ms).slideY(begin: 0.1, end: 0);
  }
}
