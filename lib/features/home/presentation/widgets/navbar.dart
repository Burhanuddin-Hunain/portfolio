import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';

class Navbar extends StatelessWidget {
  final Function(int) onNavItemTap;

  const Navbar({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            border: Border(
              bottom: BorderSide(
                color: AppTheme.primaryColor.withOpacity(0.3),
                width: 2,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo
              Text(
                "BURHAN",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4,
                      color: AppTheme.primaryColor,
                    ),
              ),
              
              // Nav Items (Desktop)
              if (!ResponsiveLayout.isMobile(context))
                Row(
                  children: List.generate(
                    AppConstants.navItems.length,
                    (index) => NavButton(
                      title: AppConstants.navItems[index],
                      onTap: () => onNavItemTap(index),
                    ),
                  ),
                ),
                
              // Menu Icon (Mobile)
              if (ResponsiveLayout.isMobile(context))
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.black,
                      builder: (context) => Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          border: Border(top: BorderSide(color: AppTheme.primaryColor, width: 2)),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            AppConstants.navItems.length,
                            (index) => ListTile(
                              title: Text(
                                AppConstants.navItems[index],
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              onTap: () {
                                Navigator.pop(context);
                                onNavItemTap(index);
                              },
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.menu, color: AppTheme.primaryColor),
                ),
            ],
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.title.toUpperCase(),
                style: TextStyle(
                  color: _isHovered ? AppTheme.primaryColor : AppTheme.textColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: _isHovered ? 20 : 0,
                color: AppTheme.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
