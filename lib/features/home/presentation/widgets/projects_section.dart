import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../../../core/utils/url_utils.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final isStackLayout = screenWidth < 1024;

    final projectWidgets = List.generate(
      _projects.length,
      (index) => HoverProjectCard(
        project: _projects[index],
        index: index,
      ),
    );

    Widget gridContent;
    if (isStackLayout) {
      gridContent = Column(
        children: projectWidgets
            .map((w) => Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: w,
                ))
            .toList(),
      );
    } else {
      gridContent = Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: projectWidgets[0]),
              const SizedBox(width: 30),
              Expanded(child: projectWidgets[1]),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: projectWidgets[2]),
              const SizedBox(width: 30),
              Expanded(child: projectWidgets[3]),
            ],
          ),
        ],
      );
    }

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
                "PORTFOLIO",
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
                "A few mobile apps I've built.",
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
                "Real products with real screens — every one designed, built, and shipped in Flutter.",
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontFamily: 'Manrope',
                  fontSize: 16.5,
                  height: 1.7,
                ),
              ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
              const SizedBox(height: 52),

              // Projects Grid
              gridContent,
            ],
          ),
        ),
      ),
    );
  }
}

class HoverProjectCard extends StatefulWidget {
  final _ProjectData project;
  final int index;

  const HoverProjectCard({
    super.key,
    required this.project,
    required this.index,
  });

  @override
  State<HoverProjectCard> createState() => _HoverProjectCardState();
}

class _HoverProjectCardState extends State<HoverProjectCard> {
  bool _isHovered = false;

  void _showProjectDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return ProjectDetailsDialogContent(project: widget.project);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final screenshots = widget.project.screenshots;
    
    // Fallback images if list is short
    final image1 = screenshots.isNotEmpty ? screenshots[0] : "";
    final image2 = screenshots.length > 1 ? screenshots[1] : (screenshots.isNotEmpty ? screenshots[0] : "");

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showProjectDetails(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.translationValues(0, _isHovered ? -7 : 0, 0),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered ? const Color(0xFF3A3A42) : AppTheme.borderSecondaryColor,
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Collage Header
              Container(
                height: isMobile ? 280 : 330,
                decoration: const BoxDecoration(
                  color: AppTheme.textLightCardColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(19)),
                ),
                child: Stack(
                  clipBehavior: Clip.antiAlias,
                  children: [
                    // Badges (Android/iOS)
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Row(
                        children: [
                          _buildBadge("Android"),
                          const SizedBox(width: 8),
                          _buildBadge("iOS"),
                        ],
                      ),
                    ),

                    // Collage Images Side-by-Side
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      top: 40,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Left Image
                          if (image1.isNotEmpty)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 26, right: 9),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                                  child: Image.asset(
                                    image1,
                                    fit: BoxFit.cover,
                                    alignment: Alignment.topCenter,
                                  ),
                                ),
                              ),
                            ),
                          // Right Image (Shifted Downward)
                          if (image2.isNotEmpty)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 9, right: 26, top: 32),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                                  child: Image.asset(
                                    image2,
                                    fit: BoxFit.cover,
                                    alignment: Alignment.topCenter,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Card Body
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 28, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      widget.project.title,
                      style: const TextStyle(
                        fontFamily: 'Sora',
                        fontWeight: FontWeight.w600,
                        fontSize: 21,
                        color: AppTheme.textColor,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Description
                    Text(
                      widget.project.description,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 15,
                        height: 1.7,
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tech Pills
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.project.tech
                          .map((t) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppTheme.borderSecondaryColor),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  t,
                                  style: const TextStyle(
                                    fontFamily: 'JetBrains Mono',
                                    fontSize: 12,
                                    color: AppTheme.textSecondaryColor,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 24),

                    // Code Link / Note
                    if (widget.project.githubUrl.isNotEmpty)
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () => UrlUtils.launchUrlString(widget.project.githubUrl),
                          child: const Text(
                            "See the code →",
                            style: TextStyle(
                              fontFamily: 'Sora',
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      )
                    else
                      const Text(
                        "// Private client code — happy to walk through it on a call.",
                        style: TextStyle(
                          fontFamily: 'JetBrains Mono',
                          fontSize: 12,
                          color: AppTheme.textSecondaryColor,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: (widget.index * 150).ms, duration: 600.ms).slideY(begin: 0.08, end: 0);
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.inkColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppTheme.textLightCardColor,
          fontFamily: 'JetBrains Mono',
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class ProjectDetailsDialogContent extends StatefulWidget {
  final _ProjectData project;

  const ProjectDetailsDialogContent({super.key, required this.project});

  @override
  State<ProjectDetailsDialogContent> createState() => _ProjectDetailsDialogContentState();
}

class _ProjectDetailsDialogContentState extends State<ProjectDetailsDialogContent> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildPhoneFrame(BuildContext context, _ProjectData project) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final double parentWidth = isMobile ? (screenWidth - 64) : 400;
    final double width = parentWidth > 250 ? 250 : parentWidth * 0.9;
    final double height = width * 2;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(width * 0.14),
        border: Border.all(color: const Color(0xFF1E1E1E), width: width * 0.03),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.11),
            child: ProjectImageSlider(
              screenshots: project.screenshots,
              controller: _pageController,
              onPageChanged: (page) => setState(() => _currentPage = page),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: width * 0.016),
              width: width * 0.28,
              height: width * 0.064,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(width * 0.032),
              ),
            ),
          ),
          if (project.screenshots.length > 1)
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  project.screenshots.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 12 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppTheme.primaryColor
                          : Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBrowserFrame(BuildContext context, _ProjectData project) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = ResponsiveLayout.isMobile(context);
    final double parentWidth = isMobile ? (screenWidth - 64) : 500;
    final double width = parentWidth > 500 ? 500 : parentWidth;
    final double height = width / 1.6;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E1E), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 24,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: const BoxDecoration(
              color: Color(0xFF1E1E1E),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Row(
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: const EdgeInsets.only(right: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == 0
                            ? Colors.red
                            : index == 1
                                ? Colors.amber
                                : Colors.green,
                      ),
                    ),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "http://localhost:3000",
                      style: TextStyle(fontSize: 8, color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              ),
              child: Stack(
                children: [
                  ProjectImageSlider(
                    screenshots: project.screenshots,
                    controller: _pageController,
                    onPageChanged: (page) => setState(() => _currentPage = page),
                  ),
                  if (project.screenshots.length > 1)
                    Positioned(
                      bottom: 12,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          project.screenshots.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == index ? 12 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? AppTheme.primaryColor
                                  : Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceSection(BuildContext context) {
    final frame = widget.project.isMobileDevice
        ? _buildPhoneFrame(context, widget.project)
        : _buildBrowserFrame(context, widget.project);

    if (widget.project.screenshots.length <= 1) {
      return Center(child: frame);
    }

    final isMobile = ResponsiveLayout.isMobile(context);

    if (isMobile) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          frame,
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: AppTheme.primaryColor, size: 24),
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              const SizedBox(width: 32),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, color: AppTheme.primaryColor, size: 24),
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ],
      );
    }

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppTheme.primaryColor, size: 28),
            onPressed: () {
              _pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
          const SizedBox(width: 8),
          frame,
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: AppTheme.primaryColor, size: 28),
            onPressed: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDialogContent(BuildContext context, bool isMobileLayout) {
    final detailsSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          widget.project.title.toUpperCase(),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppTheme.textColor,
            letterSpacing: 2,
            fontFamily: 'Sora',
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.project.tech
              .map(
                (t) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.primaryColor, width: 1),
                  ),
                  child: Text(
                    t.toUpperCase(),
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontFamily: 'JetBrains Mono',
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 24),
        const Text(
          "PROJECT OVERVIEW",
          style: TextStyle(
            color: AppTheme.primaryColor,
            fontFamily: 'Sora',
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.project.description,
          style: const TextStyle(
            color: AppTheme.textSecondaryColor,
            fontFamily: 'Manrope',
            fontSize: 16,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            if (widget.project.githubUrl.isNotEmpty) ...[
              ElevatedButton.icon(
                onPressed: () => UrlUtils.launchUrlString(widget.project.githubUrl),
                icon: Icon(
                  FontAwesomeIcons.github,
                  size: 16,
                  color: Colors.black,
                ),
                label: const Text(
                  "GITHUB",
                  style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.black,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(width: 16),
            ],
            // OutlinedButton.icon(
            //   onPressed: () => UrlUtils.launchUrlString(widget.project.liveUrl.isNotEmpty ? widget.project.liveUrl : widget.project.githubUrl),
            //   icon: Icon(
            //     FontAwesomeIcons.arrowUpRightFromSquare,
            //     size: 16,
            //     color: AppTheme.primaryColor,
            //   ),
            //   label: const Text(
            //     "LIVE PREVIEW",
            //     style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            //   ),
            //   style: OutlinedButton.styleFrom(
            //     foregroundColor: AppTheme.primaryColor,
            //     side: const BorderSide(color: AppTheme.primaryColor, width: 2),
            //     shape: const RoundedRectangleBorder(
            //       borderRadius: BorderRadius.zero,
            //     ),
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 24,
            //       vertical: 16,
            //     ),
            //   ),
            // ),
          ],
        ),
      ],
    );

    if (isMobileLayout) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDeviceSection(context),
          const SizedBox(height: 40),
          detailsSection,
        ],
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: _buildDeviceSection(context),
          ),
          const SizedBox(width: 48),
          Expanded(
            flex: 2,
            child: detailsSection,
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(isMobile ? 12 : 40),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1000),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.borderSecondaryColor),
          ),
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.all(isMobile ? 16 : 32),
                child: ResponsiveLayout(
                  mobile: _buildDialogContent(context, true),
                  desktop: _buildDialogContent(context, false),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  color: AppTheme.cardColor.withOpacity(0.8),
                  child: IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppTheme.primaryColor,
                      size: 24,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectImageSlider extends StatelessWidget {
  final List<String> screenshots;
  final PageController controller;
  final ValueChanged<int>? onPageChanged;

  const ProjectImageSlider({
    super.key,
    required this.screenshots,
    required this.controller,
    this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (screenshots.isEmpty) {
      return const Center(child: Text("No screenshots available"));
    }

    return PageView.builder(
      controller: controller,
      itemCount: screenshots.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        final path = screenshots[index];
        return Container(
          color: Colors.black,
          child: Image(
            image: path.startsWith('http')
                ? NetworkImage(path) as ImageProvider
                : AssetImage(path),
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }
}

class _ProjectData {
  final String title;
  final String description;
  final String imageUrl;
  final List<String> tech;
  final bool isMobileDevice;
  final List<String> screenshots;
  final String githubUrl;
  final String liveUrl;

  _ProjectData({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.tech,
    required this.isMobileDevice,
    required this.screenshots,
    required this.githubUrl,
    required this.liveUrl,
  });
}

final List<_ProjectData> _projects = [
  _ProjectData(
    title: "FMB Fifty3",
    description:
        "Community members needed one place to see upcoming thalis and RSVP without the phone-tree chaos. Built on BLoC because RSVP is event-driven — every tap has to survive a flaky connection and reconcile cleanly when the network returns — with a typed Dio + Retrofit API layer and Hive caching the schedule so the app opens instantly offline. In production for the Dawoodi Bohra community.",
    imageUrl: "assets/projects/fmb_image/img_5.png",
    tech: ["Flutter", "BLoC", "Hive", "Dio", "Retrofit", "GetIt"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/fmb_image/img_5.png",
      "assets/projects/fmb_image/img_1.png",
      "assets/projects/fmb_image/img.png",
      "assets/projects/fmb_image/img_2.png",
      "assets/projects/fmb_image/img_3.png",
      "assets/projects/fmb_image/img_4.png",
    ],
    githubUrl: "",
    liveUrl: "",
  ),
  _ProjectData(
    title: "BillFlow",
    description:
        "Small operators juggle invoices across spreadsheets and chat threads. BillFlow keeps the whole pipeline on-device: Hive for local-first invoice storage, the pdf package rendering receipts with no server round-trip — generating and sharing an invoice works offline, every time. BLoC keeps invoice state separate from the PDF pipeline. The repo is public — the code shows the structure, not just the screenshots.",
    imageUrl: "assets/projects/bill_flow_image/bill_1.png",
    tech: ["Flutter", "BLoC", "Hive", "pdf", "share_plus"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/bill_flow_image/bill_1.png",
      "assets/projects/bill_flow_image/bill_3.png",
      "assets/projects/bill_flow_image/bill_2.png",
      "assets/projects/bill_flow_image/bill_4.png",
    ],
    githubUrl: "https://github.com/Burhanuddin-Hunain/billFlow",
    liveUrl: "https://github.com/Burhanuddin-Hunain/billFlow",
  ),
  _ProjectData(
    title: "SwiftCart",
    description:
        "A complete e-commerce flow — catalog, cart, checkout with safe mock payments — built to demonstrate clean architecture in practice. Domain, data, and presentation layers strictly separated so the backend could be swapped without touching the UI; Provider because cart state is shallow and didn't warrant heavier machinery. Public repo: read the architecture before you read the screenshots.",
    imageUrl: "assets/projects/shopping/shop1.png",
    tech: ["Flutter", "Provider", "SQLite"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/shopping/shop1.png",
      "assets/projects/shopping/shop2.png",
      "assets/projects/shopping/shop3.png",
      "assets/projects/shopping/shop4.png",
    ],
    githubUrl: "https://github.com/Burhanuddin-Hunain/shopping",
    liveUrl: "https://github.com/Burhanuddin-Hunain/shopping",
  ),
  _ProjectData(
    title: "Search Quran",
    description:
        "Looking up a verse should be instant — including offline. The full text lives in a local SQLite database with indexed search, so results appear as you type with zero network dependency; bookmarks and translations stored locally too. The right call for an app people reach for mid-recitation. In production.",
    imageUrl: "assets/projects/quran/search_1.jpg",
    tech: ["Flutter", "Provider", "SQLite"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/quran/search_1.jpg",
      "assets/projects/quran/search_3.jpg",
      "assets/projects/quran/search_2.jpg",
      "assets/projects/quran/search_4.jpg",
      "assets/projects/quran/search_5.jpg",
    ],
    githubUrl: "",
    liveUrl: "",
  ),
];
