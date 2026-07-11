import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
                "ABOUT ME",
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
          ResponsiveLayout(
            mobile: _buildAboutContent(context, true),
            desktop: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildAboutContent(context, false)),
                const SizedBox(width: 60),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: _buildProfileImage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutContent(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "I am a problem solver at heart. My journey in technology began with curiosity about how things work and has grown into a passion for building efficient, scalable, and user-focused digital experiences.",
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: isMobile ? 24 : 30,
                fontWeight: FontWeight.w900,
                height: 1.2,
                color: Colors.white,
              ),
        ),
        const SizedBox(height: 32),
        Text(
          "Based in Karachi, Pakistan, I specialize in Flutter development, building efficient, scalable, and user-focused mobile applications that turn ideas into real digital products.",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.8),
        ),
        const SizedBox(height: 48),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildTechChip("FLUTTER"),
            _buildTechChip("DART"),
            _buildTechChip("RIVERPOD / BLOC"),
            _buildTechChip("FIREBASE"),
            _buildTechChip("REST APIS"),
              _buildTechChip("GIT & CI/CD"),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 400.ms, duration: 800.ms);
  }

  Widget _buildTechChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.primaryColor, width: 1.5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: 350,
      height: 450,
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.primaryColor, width: 4),
        image: const DecorationImage(
          image: AssetImage("assets/projects/my_img_stylized.png"),
          fit: BoxFit.cover,
        ),
      ),
    ).animate().fadeIn(delay: 600.ms).move(begin: const Offset(20, 20), end: const Offset(0, 0));
  }
}
