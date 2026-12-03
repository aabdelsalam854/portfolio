import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/external_links.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../widgets/panel.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionHeader(
          kicker: 'PROJECTS',
          subtitle: '/// SELECTED FLUTTER APPS',
          title: 'Featured Projects',
          description: 'A selection of mobile products spanning point-of-sale, team management, healthcare, marketplaces, and e-commerce.',
          color: AppColors.secondary,
        ),
        ResponsiveGrid(
          columns: context.isDesktop ? 2 : 1,
          gap: 24,
          children: [for (final p in projects) ProjectCard(p)],
        ),
      ],
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard(this.project, {super.key});

  final Project project;

  static const _tagColors = [
    AppColors.primary,
    AppColors.primary,
    AppColors.secondary,
    AppColors.tertiary,
    AppColors.onVariant,
  ];

  @override
  Widget build(BuildContext context) {
    final p = project;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(p),
          const SizedBox(height: 16),
          _Banner(p),
          const SizedBox(height: 16),
          _SummaryBox(p),
          const SizedBox(height: 16),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < p.tags.length; i++)
                TagChip(p.tags[i], _tagColors[i % _tagColors.length]),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (final link in p.links)
                TextButton.icon(
                  onPressed: () => openExternalUrl(context, link.url),
                  icon: const Icon(Icons.open_in_new, size: 14),
                  label: Text(
                    link.label,
                    style: AppText.mono(11, w: FontWeight.w600),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.secondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.p);

  final Project p;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: p.accent.faded(.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(p.icon, size: 20, color: p.accent),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.title, style: AppText.inter(20, w: FontWeight.w700)),
                    Text(
                      p.subtitle,
                      style: AppText.mono(11, c: AppColors.secondary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.highest,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(p.badgeIcon, size: 13, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(p.badge, style: AppText.mono(10, w: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Banner extends StatefulWidget {
  const _Banner(this.p);

  final Project p;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  late final PageController _pageController;
  PageController? _previewPageController;
  Timer? _zoomTimer;
  Timer? _dismissTimer;
  OverlayEntry? _imagePreviewEntry;
  bool _isHoveringSourceImage = false;
  bool _isHoveringPreview = false;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _zoomTimer?.cancel();
    _dismissTimer?.cancel();
    _imagePreviewEntry?.remove();
    _previewPageController?.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    if (p.images.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 208,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ScrollConfiguration(
                behavior: _CarouselScrollBehavior(),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: p.images.length,
                  onPageChanged: _onCarouselPageChanged,
                  itemBuilder: (context, index) => MouseRegion(
                    cursor: SystemMouseCursors.zoomIn,
                    onEnter: (_) => _onSourceImageEnter(),
                    onExit: (_) => _onSourceImageExit(),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _openImageViewer,
                      child: Image.asset(
                        p.images[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: AppColors.lowest,
                          alignment: Alignment.center,
                          child: Icon(
                            p.icon,
                            size: 72,
                            color: p.accent.faded(.4),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 8,
                top: 0,
                bottom: 0,
                child: _CarouselArrow(
                  icon: Icons.chevron_left,
                  onPressed: () => _showPage(_currentPage - 1, p.images.length),
                ),
              ),
              Positioned(
                right: 8,
                top: 0,
                bottom: 0,
                child: _CarouselArrow(
                  icon: Icons.chevron_right,
                  onPressed: () => _showPage(_currentPage + 1, p.images.length),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 22, 12, 9),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: .68),
                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: _BannerLabel(p.bannerLeft)),
                      const SizedBox(width: 8),
                      _BannerLabel(p.bannerRight),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var index = 0; index < p.images.length; index++)
                      GestureDetector(
                        onTap: () => _showPage(index, p.images.length),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: index == _currentPage ? 18 : 7,
                          height: 7,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: index == _currentPage
                                ? Colors.white
                                : Colors.white.withValues(alpha: .55),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      height: 208,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [p.accent.faded(.25), AppColors.lowest],
        ),
      ),
      child: Stack(
        children: [
          Center(child: Icon(p.icon, size: 72, color: p.accent.faded(.35))),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lowest.faded(.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      p.bannerLeft,
                      style: AppText.mono(
                        11,
                        w: FontWeight.w600,
                        c: AppColors.secondary,
                        ls: 1,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.high,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    p.bannerRight,
                    style: AppText.mono(11, w: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showPage(int index, int itemCount) {
    final nextIndex = index.clamp(0, itemCount - 1).toInt();
    final controller = _previewPageController ?? _pageController;
    if (!controller.hasClients) return;
    controller.animateToPage(
      nextIndex,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  Future<void> _openImageViewer() async {
    _zoomTimer?.cancel();
    _zoomTimer = null;
    _hideImagePreview();
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .88),
      builder: (_) => _ImageViewerDialog(
        images: widget.p.images,
        initialPage: _currentPage,
      ),
    );
  }

  void _scheduleImagePreview() {
    _zoomTimer?.cancel();
    _zoomTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted || _imagePreviewEntry != null) return;

      _previewPageController = PageController(initialPage: _currentPage);
      final overlay = Overlay.of(context, rootOverlay: true);
      _imagePreviewEntry = OverlayEntry(
        builder: (overlayContext) {
          final screenSize = MediaQuery.sizeOf(overlayContext);
          final maxWidth = (screenSize.width * .82)
              .clamp(0.0, 900.0)
              .toDouble();
          final maxHeight = (screenSize.height * .78)
              .clamp(0.0, 640.0)
              .toDouble();
          final previewWidth = math
              .min(maxWidth, maxHeight * 16 / 9)
              .toDouble();
          final previewHeight = previewWidth * 9 / 16;

          return Positioned.fill(
            child: Center(
              child: MouseRegion(
                onEnter: (_) => _onPreviewEnter(),
                onExit: (_) => _onPreviewExit(),
                child: Container(
                  width: previewWidth,
                  height: previewHeight,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .24),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .4),
                        blurRadius: 36,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ScrollConfiguration(
                        behavior: _CarouselScrollBehavior(),
                        child: PageView.builder(
                          controller: _previewPageController,
                          itemCount: widget.p.images.length,
                          onPageChanged: _onPreviewPageChanged,
                          itemBuilder: (context, index) => Image.asset(
                            widget.p.images[index],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 8,
                        top: 0,
                        bottom: 0,
                        child: _CarouselArrow(
                          icon: Icons.chevron_left,
                          onPressed: () => _showPage(
                            _currentPage - 1,
                            widget.p.images.length,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: _CarouselArrow(
                          icon: Icons.chevron_right,
                          onPressed: () => _showPage(
                            _currentPage + 1,
                            widget.p.images.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
      overlay.insert(_imagePreviewEntry!);
    });
  }

  void _onSourceImageEnter() {
    _isHoveringSourceImage = true;
    _dismissTimer?.cancel();
    _scheduleImagePreview();
  }

  void _onSourceImageExit() {
    _isHoveringSourceImage = false;
    _zoomTimer?.cancel();
    _zoomTimer = null;
    if (_imagePreviewEntry != null) {
      _schedulePreviewDismiss(const Duration(milliseconds: 700));
    }
  }

  void _onPreviewEnter() {
    _isHoveringPreview = true;
    _dismissTimer?.cancel();
  }

  void _onPreviewExit() {
    _isHoveringPreview = false;
    _schedulePreviewDismiss(const Duration(milliseconds: 100));
  }

  void _schedulePreviewDismiss(Duration delay) {
    _dismissTimer?.cancel();
    _dismissTimer = Timer(delay, () {
      if (!_isHoveringSourceImage && !_isHoveringPreview) {
        _hideImagePreview();
      }
    });
  }

  void _hideImagePreview() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _imagePreviewEntry?.remove();
    _imagePreviewEntry = null;
    _previewPageController?.dispose();
    _previewPageController = null;
  }

  void _onCarouselPageChanged(int index) {
    if (_currentPage != index) setState(() => _currentPage = index);
    final previewController = _previewPageController;
    if (previewController != null &&
        previewController.hasClients &&
        previewController.page?.round() != index) {
      previewController.jumpToPage(index);
    }
  }

  void _onPreviewPageChanged(int index) {
    if (_currentPage != index) setState(() => _currentPage = index);
    if (_pageController.hasClients && _pageController.page?.round() != index) {
      _pageController.jumpToPage(index);
    }
  }
}

class _ImageViewerDialog extends StatefulWidget {
  const _ImageViewerDialog({required this.images, required this.initialPage});

  final List<String> images;
  final int initialPage;

  @override
  State<_ImageViewerDialog> createState() => _ImageViewerDialogState();
}

class _ImageViewerDialogState extends State<_ImageViewerDialog> {
  late final PageController _pageController;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage;
    _pageController = PageController(initialPage: widget.initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showPage(int offset) {
    final nextPage = (_currentPage + offset)
        .clamp(0, widget.images.length - 1)
        .toInt();
    _pageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 1100,
          maxHeight: screenSize.height * .88,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            color: const Color(0xFF090B10),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_currentPage + 1} / ${widget.images.length}',
                        style: AppText.mono(12, c: AppColors.onVariant),
                      ),
                      IconButton(
                        tooltip: 'Close image',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ScrollConfiguration(
                        behavior: _CarouselScrollBehavior(),
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: widget.images.length,
                          onPageChanged: (index) =>
                              setState(() => _currentPage = index),
                          itemBuilder: (context, index) => InteractiveViewer(
                            minScale: 1,
                            maxScale: 4,
                            child: Image.asset(
                              widget.images[index],
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  color: Colors.white54,
                                  size: 48,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (widget.images.length > 1) ...[
                        Positioned(
                          left: 8,
                          top: 0,
                          bottom: 0,
                          child: _CarouselArrow(
                            icon: Icons.chevron_left,
                            onPressed: () => _showPage(-1),
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 0,
                          bottom: 0,
                          child: _CarouselArrow(
                            icon: Icons.chevron_right,
                            onPressed: () => _showPage(1),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarouselScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    ...super.dragDevices,
    PointerDeviceKind.mouse,
  };
}

class _CarouselArrow extends StatelessWidget {
  const _CarouselArrow({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton.filledTonal(
        onPressed: onPressed,
        icon: Icon(icon),
        style: IconButton.styleFrom(
          backgroundColor: Colors.black.withValues(alpha: .48),
          foregroundColor: Colors.white,
          minimumSize: const Size(34, 34),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

class _BannerLabel extends StatelessWidget {
  const _BannerLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lowest.faded(.88),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: AppText.mono(
          11,
          w: FontWeight.w600,
          c: AppColors.secondary,
          ls: 1,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _SummaryBox extends StatelessWidget {
  const _SummaryBox(this.p);

  final Project p;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.lowest.faded(.7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text('PROJECT SUMMARY', style: AppText.mono(11)),
              Text(
                p.summary,
                style: AppText.mono(12, w: FontWeight.w700, c: p.accent),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            p.description,
            style: AppText.inter(12, h: 1.5, c: AppColors.onVariant),
          ),
        ],
      ),
    );
  }
}
