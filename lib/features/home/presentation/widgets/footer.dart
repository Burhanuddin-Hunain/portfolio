import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/url_utils.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48),
      color: AppTheme.backgroundColor,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(FontAwesomeIcons.github, AppConstants.github),
              const SizedBox(width: 24),
              _buildSocialIcon(FontAwesomeIcons.linkedin, AppConstants.linkedin),
              const SizedBox(width: 24),
              _buildSocialIcon(FontAwesomeIcons.twitter, AppConstants.twitter),
              const SizedBox(width: 24),
              _buildSocialIcon(Icons.email, "mailto:${AppConstants.email}"),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            "Designed & Built by ${AppConstants.name}",
            style: const TextStyle(
              color: AppTheme.textSecondaryColor,
              fontFamily: 'Courier',
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "© 2024 All Rights Reserved",
            style: TextStyle(
              color: AppTheme.textSecondaryColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return IconButton(
      onPressed: () => UrlUtils.launchUrlString(url),
      icon: Icon(icon, color: AppTheme.textSecondaryColor, size: 20),
      hoverColor: AppTheme.primaryColor.withOpacity(0.1),
      splashRadius: 24,
    );
  }
}
