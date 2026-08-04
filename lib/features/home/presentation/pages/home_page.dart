import 'package:flutter/material.dart';
import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';
import '../../../../core/widgets/particle_background.dart';
import '../../../../core/widgets/custom_cursor.dart';
import '../../../../core/widgets/responsive_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(76 + MediaQuery.paddingOf(context).top),
        child: Navbar(
          onNavItemTap: (index) {
            switch (index) {
              case 0: _scrollToSection(_projectsKey); break; // Work
              case 1: _scrollToSection(_skillsKey); break; // What I do
              case 2: _scrollToSection(_aboutKey); break; // About
            }
          },
        ),
      ),
      body: Stack(
        children: [
          const ParticleBackground(),
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(
                  onViewWorkTap: () => _scrollToSection(_projectsKey),
                  onContactTap: () => _scrollToSection(_contactKey),
                ),
                SkillsSection(key: _skillsKey),
                ProjectsSection(key: _projectsKey),
                AboutSection(key: _aboutKey),
                ContactSection(key: _contactKey),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );

    // Only show custom cursor on desktop web
    if (ResponsiveLayout.isDesktop(context)) {
      return CustomCursor(child: content);
    }
    return content;
  }
}
