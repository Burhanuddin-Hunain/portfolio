import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../../../core/utils/url_utils.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final double horizontalPadding = isMobile ? 24 : 80;

    return Container(
      width: double.infinity,
      color: AppTheme.backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 92),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1180),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: isMobile ? 48 : 80,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF15170D),
                  Color(0xFF101012),
                ],
                stops: [0.0, 0.6],
              ),
              border: Border.all(color: const Color(0xFF2E331B), width: 1),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Eyebrow
                const Text(
                  "CONTACT",
                  style: TextStyle(
                    fontFamily: 'JetBrains Mono',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryColor,
                    letterSpacing: 2.5,
                  ),
                ).animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 20),

                // Heading
                Text(
                  "Ready when you are.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Sora',
                    fontWeight: FontWeight.w800,
                    fontSize: isMobile ? 28 : 44,
                    height: 1.15,
                    letterSpacing: -1.0,
                    color: AppTheme.textColor,
                  ),
                ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                const SizedBox(height: 20),

                // Lede
                const Text(
                  "Send a short note about what you're building. If it's a fit, we scope it on a call.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.textSecondaryColor,
                    fontFamily: 'Manrope',
                    fontSize: 18,
                    height: 1.7,
                  ),
                ).animate().fadeIn(delay: 350.ms, duration: 600.ms),
                const SizedBox(height: 40),

                // Links Wrap
                Wrap(
                  spacing: 24,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _buildEmailButton(),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => UrlUtils.sendEmail(AppConstants.email),
                        child: const Text(
                          AppConstants.email,
                          style: TextStyle(
                            fontFamily: 'JetBrains Mono',
                            fontSize: 16,
                            color: AppTheme.primaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 500.ms, duration: 600.ms),
                const SizedBox(height: 24),

                // Meta Info
                const Text(
                  "I reply within 24 hours.",
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15,
                    color: AppTheme.textSecondaryColor,
                  ),
                ).animate().fadeIn(delay: 600.ms),
                const SizedBox(height: 4),
                const Text(
                  "Based in Karachi, working with clients worldwide.",
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15,
                    color: AppTheme.textSecondaryColor,
                  ),
                ).animate().fadeIn(delay: 650.ms),
                const SizedBox(height: 26),

                // Aux Links
                Wrap(
                  spacing: 24,
                  children: [
                    _buildAuxLink("GitHub", AppConstants.github),
                    _buildAuxLink("LinkedIn", AppConstants.linkedin),
                  ],
                ).animate().fadeIn(delay: 750.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => UrlUtils.sendEmail(AppConstants.email),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            "Email me",
            style: TextStyle(
              color: AppTheme.inkColor,
              fontFamily: 'Sora',
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuxLink(String title, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => UrlUtils.launchUrlString(url),
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'JetBrains Mono',
            fontSize: 14,
            color: AppTheme.textColor,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}
