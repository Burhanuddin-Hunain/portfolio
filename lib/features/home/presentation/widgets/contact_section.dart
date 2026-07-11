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
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : size.width * 0.1,
        vertical: 140,
      ),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              color: AppTheme.primaryColor,
              child: const Text(
                "READY TO LAUNCH?",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontSize: 14,
                ),
              ),
            ).animate().fadeIn(),
            const SizedBox(height: 48),
            Text(
              "LET'S BUILD\nTHE FUTURE.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: isMobile ? 48 : 96,
                    height: 1.0,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 64),
            ElevatedButton(
              onPressed: () => UrlUtils.sendEmail(AppConstants.email),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 32),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              child: const Text(
                "CONTACT ME",
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: 4),
              ),
            ).animate().fadeIn(delay: 400.ms).scale(begin: const Offset(0.9, 0.9)),
          ],
        ),
      ),
    );
  }
}
