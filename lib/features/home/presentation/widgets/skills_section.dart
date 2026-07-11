import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : size.width * 0.1,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 2,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(width: 16),
              Text(
                "SKILLS & EXPERTISE",
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontSize: 16,
                ),
              ),
            ],
          ).animate().fadeIn(duration: 800.ms),
          const SizedBox(height: 48),
          isMobile
              ? Column(
                  children: List.generate(
                    _skills.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: HoverSkillCard(
                        skill: _skills[index],
                        index: index,
                      ),
                    ),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ResponsiveLayout.isTablet(context) ? 2 : 3,
                    crossAxisSpacing: 24,
                    mainAxisSpacing: 24,
                    childAspectRatio: ResponsiveLayout.isTablet(context) ? 1.4 : 1.25,
                  ),
                  itemCount: _skills.length,
                  itemBuilder: (context, index) {
                    final skill = _skills[index];
                    return HoverSkillCard(skill: skill, index: index);
                  },
                ),
        ],
      ),
    );
  }
}

class HoverSkillCard extends StatefulWidget {
  final _SkillData skill;
  final int index;

  const HoverSkillCard({super.key, required this.skill, required this.index});

  @override
  State<HoverSkillCard> createState() => _HoverSkillCardState();
}

class _HoverSkillCardState extends State<HoverSkillCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.primaryColor : AppTheme.cardColor,
          borderRadius: BorderRadius.zero, // Industrial square edges
          border: Border.all(
            color: AppTheme.primaryColor,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.skill.icon,
              color: _isHovered ? Colors.black : AppTheme.primaryColor,
              size: 28,
            ),
            const SizedBox(height: 12),
            Text(
              widget.skill.title.toUpperCase(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: _isHovered ? Colors.black : AppTheme.textColor,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.skill.description,
              style: TextStyle(
                color: _isHovered ? Colors.black.withOpacity(0.7) : AppTheme.textSecondaryColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (widget.index * 100).ms, duration: 600.ms).slideY(begin: 0.1, end: 0);
  }
}

class _SkillData {
  final String title;
  final String description;
  final IconData icon;

  _SkillData(this.title, this.description, this.icon);
}

final List<_SkillData> _skills = [
  _SkillData("Flutter & Dart", "High-performance apps for iOS, Android, Web & Desktop from a single codebase.", FontAwesomeIcons.mobileScreenButton),
  _SkillData("State Management", "Robust and reactive state management using Riverpod, BLoC, and Provider.", FontAwesomeIcons.networkWired),
  _SkillData("UI/UX & Animation", "Creating clean, user-friendly, and responsive interfaces with a focus on usability and visual consistency.", FontAwesomeIcons.palette),
  _SkillData("Platform Channels", "Basic understanding of integrating native Android/iOS code with Flutter using Method Channels.", FontAwesomeIcons.code),
  _SkillData("Backend Integration", "Seamless API connections with Firebase, Supabase, and REST/GraphQL APIs.", FontAwesomeIcons.server),
  _SkillData("Testing & CI/CD", "Quality assurance through unit, widget, and integration tests with automated delivery.", FontAwesomeIcons.flask),
];
