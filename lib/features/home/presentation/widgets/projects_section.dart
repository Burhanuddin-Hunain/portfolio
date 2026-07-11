import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../../../core/utils/url_utils.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
              Container(width: 50, height: 2, color: AppTheme.primaryColor),
              const SizedBox(width: 16),
              Text(
                "FEATURED WORK",
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontSize: 16,
                ),
              ),
            ],
          ).animate().fadeIn(duration: 800.ms),
          const SizedBox(height: 80),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _projects.length,
            separatorBuilder: (context, index) => const SizedBox(height: 100),
            itemBuilder: (context, index) {
              final project = _projects[index];
              return ProjectItem(
                project: project,
                index: index,
                isReverse: index % 2 != 0,
                isMobile: isMobile,
              );
            },
          ),
        ],
      ),
    );
  }
}

class ProjectItem extends StatefulWidget {
  final _ProjectData project;
  final int index;
  final bool isReverse;
  final bool isMobile;

  const ProjectItem({
    super.key,
    required this.project,
    required this.index,
    required this.isReverse,
    required this.isMobile,
  });

  @override
  State<ProjectItem> createState() => _ProjectItemState();
}

class _ProjectItemState extends State<ProjectItem> {
  bool _isHovered = false;

  void _showProjectDetails(BuildContext context, _ProjectData project) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return ProjectDetailsDialogContent(project: project);
      },
    );
  }

  Widget _buildCardImage(ImageProvider imageProvider) {
    if (!widget.project.isMobileDevice) {
      return Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: imageProvider,
            fit: BoxFit.cover,
            colorFilter: _isHovered
                ? null
                : ColorFilter.mode(
                    Colors.black.withOpacity(0.5),
                    BlendMode.darken,
                  ),
          ),
        ),
      );
    }

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image(
            image: imageProvider,
            fit: BoxFit.cover,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              color: Colors.black.withOpacity(_isHovered ? 0.3 : 0.6),
            ),
          ),
          Center(
            child: Container(
              width: 160,
              height: 320,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primaryColor, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  color: Colors.black,
                  child: Image(
                    image: imageProvider,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = widget.project.imageUrl.startsWith('http')
        ? NetworkImage(widget.project.imageUrl) as ImageProvider
        : AssetImage(widget.project.imageUrl);

    final imageCard = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showProjectDetails(context, widget.project),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          height: 400,
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.primaryColor, width: 2),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildCardImage(imageProvider),
              if (!_isHovered)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    color: AppTheme.primaryColor,
                    child: const Icon(
                      FontAwesomeIcons.expand,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    final detailsColumn = Column(
      crossAxisAlignment: widget.isMobile
          ? CrossAxisAlignment.start
          : (widget.isReverse ? CrossAxisAlignment.start : CrossAxisAlignment.end),
      children: [
        Text(
          widget.project.title.toUpperCase(),
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: AppTheme.textColor,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: () => _showProjectDetails(context, widget.project),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: const BoxDecoration(
                color: AppTheme.cardColor,
                border: Border(
                  left: BorderSide(color: AppTheme.primaryColor, width: 4),
                ),
              ),
              child: Text(
                widget.project.description,
                textAlign: widget.isMobile
                    ? TextAlign.left
                    : (widget.isReverse ? TextAlign.left : TextAlign.right),
                style: const TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          children: widget.project.tech
              .map(
                (t) => Text(
                  t.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: widget.isMobile
              ? MainAxisAlignment.start
              : (widget.isReverse ? MainAxisAlignment.start : MainAxisAlignment.end),
          children: [
            IconButton(
              onPressed: () =>
                  UrlUtils.launchUrlString(widget.project.githubUrl),
              icon: const Icon(
                FontAwesomeIcons.github,
                color: AppTheme.primaryColor,
              ),
            ),
            IconButton(
              onPressed: () => _showProjectDetails(context, widget.project),
              icon: const Icon(
                FontAwesomeIcons.images,
                color: AppTheme.primaryColor,
              ),
              tooltip: 'View screenshots',
            ),
          ],
        ),
      ],
    );

    if (widget.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          imageCard,
          const SizedBox(height: 32),
          detailsColumn,
        ],
      );
    } else {
      return Row(
        children: widget.isReverse
            ? [
                Expanded(flex: 2, child: detailsColumn),
                const SizedBox(width: 40),
                Expanded(flex: 3, child: imageCard),
              ]
            : [
                Expanded(flex: 3, child: imageCard),
                const SizedBox(width: 40),
                Expanded(flex: 2, child: detailsColumn),
              ],
      );
    }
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
            fontSize: 16,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: () => UrlUtils.launchUrlString(widget.project.githubUrl),
              icon: const Icon(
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
            // OutlinedButton.icon(
            //   onPressed: () => UrlUtils.launchUrlString(widget.project.liveUrl),
            //   icon: const Icon(
            //     FontAwesomeIcons.externalLinkAlt,
            //     size: 16,
            //     color: AppTheme.primaryColor,
            //   ),
            //   label: const Text(
            //     "LIVE DEMO",
            //     style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            //   ),
            //   style: OutlinedButton.styleFrom(
            //     foregroundColor: AppTheme.primaryColor,
            //     side: const BorderSide(
            //       color: AppTheme.primaryColor,
            //       width: 1.5,
            //     ),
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
          const SizedBox(height: 16),
          _buildDeviceSection(context),
          const SizedBox(height: 32),
          detailsSection,
        ],
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: _buildDeviceSection(context),
          ),
          const SizedBox(width: 40),
          Expanded(
            flex: 4,
            child: detailsSection,
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: 950,
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            border: Border.all(color: AppTheme.primaryColor, width: 2),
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
    title: "FMB FIFTHY3",
    description:
        "FMB Fifty3 App is a platform exclusive for the Dawoodi Bohra Community.The App allows easy access to upcoming thalis, one-touch RSVP, and profile updates.",
    imageUrl: "assets/projects/fmb_image/img_5.png",
    tech: ["Flutter", "Dart", "BLoC", "Hive", "Dio", "Retrofit", "GetIt"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/fmb_image/img.png",
      "assets/projects/fmb_image/img_1.png",
      "assets/projects/fmb_image/img_2.png",
      "assets/projects/fmb_image/img_3.png",
      "assets/projects/fmb_image/img_4.png",
    ],
    githubUrl: "https://github.com/Burhanuddin-Hunain/fmb_rsvp",
    liveUrl: "https://github.com/burhan-ahmed/fmb-mobile",
  ),
  _ProjectData(
    title: "BillFlow",
    description:
        "A comprehensive invoicing and billing management application. Provides automated invoice generation, real-time payment status tracking, PDF receipt generation, and sharing integrations.",
    imageUrl: "assets/projects/bill_flow_image/bill_1.png",
    tech: ["Flutter", "Dart", "Bloc", "Hive", "PDF", "Share Plus"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/bill_flow_image/bill_1.png",
      "assets/projects/bill_flow_image/bill_2.png",
      "assets/projects/bill_flow_image/bill_3.png",
      "assets/projects/bill_flow_image/bill_4.png",
    ],
    githubUrl: "https://github.com/Burhanuddin-Hunain/billflow",
    liveUrl: "https://github.com/Burhanuddin-Hunain/billflow",
  ),
  _ProjectData(
    title: "SwiftCart",
    description:
        "A modern e-commerce mobile application featuring an elegant shopping experience. Built with clean architecture, catalog viewing, an intuitive shopping cart system, and safe mock payments.",
    imageUrl: "assets/projects/shopping/shop1.png",
    tech: ["Flutter", "Dart", "Provider", "SQLite", "E-Commerce"],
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
        "A specialized search application for the Holy Quran. It allows users to quickly search, read, bookmark, and review verses, complete with translation details and smooth navigation.",
    imageUrl: "assets/projects/quran/search_1.jpg",
    tech: ["Flutter", "Dart", "Provider", "SQLite", "Text Search"],
    isMobileDevice: true,
    screenshots: [
      "assets/projects/quran/search_1.jpg",
      "assets/projects/quran/search_2.jpg",
      "assets/projects/quran/search_3.jpg",
      "assets/projects/quran/search_4.jpg",
      "assets/projects/quran/search_5.jpg",
    ],
    githubUrl: "https://github.com/Burhanuddin-Hunain/quran_search",
    liveUrl: "https://github.com/Burhanuddin-Hunain/quran_search",
  ),
];
