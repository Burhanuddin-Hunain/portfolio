import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../../../core/utils/url_utils.dart';

class Navbar extends StatelessWidget {
  final Function(int) onNavItemTap;

  const Navbar({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    
    Widget navBarBody = Container(
      height: 76 + MediaQuery.paddingOf(context).top,
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: MediaQuery.paddingOf(context).top,
      ),
      decoration: BoxDecoration(
        color: isMobile ? AppTheme.backgroundColor : const Color(0xE60C0C0E),
        border: const Border(
          bottom: BorderSide(
            color: AppTheme.borderSecondaryColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          GestureDetector(
            onTap: () => onNavItemTap(0),
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "BH",
                    style: TextStyle(
                      color: AppTheme.inkColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      fontFamily: 'Sora',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  "burhanuddin hunain",
                  style: TextStyle(
                    color: AppTheme.textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    fontFamily: 'Sora',
                  ),
                ),
              ],
            ),
          ),
          
          // Nav Area (Desktop)
          if (!isMobile)
            Row(
              children: [
                ...List.generate(
                  AppConstants.navItems.length,
                  (index) => NavButton(
                    title: AppConstants.navItems[index],
                    onTap: () => onNavItemTap(index),
                  ),
                ),
                const SizedBox(width: 12),
                const HeaderCta(),
              ],
            ),
            
          // Menu Icon (Mobile)
          if (isMobile)
            MobileMenuButton(onNavItemTap: onNavItemTap),
        ],
      ),
    );

    if (isMobile) {
      return navBarBody;
    }

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: navBarBody,
      ),
    );
  }
}

class HeaderCta extends StatefulWidget {
  const HeaderCta({super.key});

  @override
  State<HeaderCta> createState() => _HeaderCtaState();
}

class _HeaderCtaState extends State<HeaderCta> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => UrlUtils.sendEmail(AppConstants.email),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: _isHovered ? const Color(0xFFD8FA5C) : AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            "Email me",
            style: TextStyle(
              color: AppTheme.inkColor,
              fontWeight: FontWeight.w600,
              fontSize: 14,
              fontFamily: 'Sora',
            ),
          ),
        ),
      ),
    );
  }
}

class MobileMenuButton extends StatelessWidget {
  final Function(int) onNavItemTap;
  const MobileMenuButton({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: AppTheme.backgroundColor,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppTheme.borderSecondaryColor, width: 1),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...List.generate(
                  AppConstants.navItems.length,
                  (index) => ListTile(
                    title: Text(
                      AppConstants.navItems[index],
                      style: const TextStyle(
                        color: AppTheme.textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Sora',
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Future.delayed(const Duration(milliseconds: 300), () {
                        onNavItemTap(index);
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const HeaderCta(),
              ],
            ),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.borderSecondaryColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          "Menu",
          style: TextStyle(
            color: AppTheme.textColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            fontFamily: 'JetBrains Mono',
          ),
        ),
      ),
    );
  }
}

class NavButton extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const NavButton({super.key, required this.title, required this.onTap});

  @override
  State<NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Text(
            widget.title,
            style: TextStyle(
              color: _isHovered ? AppTheme.primaryColor : AppTheme.textSecondaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 15,
              fontFamily: 'Manrope',
            ),
          ),
        ),
      ),
    );
  }
}
