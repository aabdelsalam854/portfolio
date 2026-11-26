import 'package:flutter/material.dart';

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
          description:
              'A selection of mobile products spanning point-of-sale, team management, healthcare, marketplaces, and e-commerce.',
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
                  label: Text(link.label, style: AppText.mono(11, w: FontWeight.w600)),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.secondary,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                    Text(p.subtitle,
                        style: AppText.mono(11, c: AppColors.secondary),
                        overflow: TextOverflow.ellipsis),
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
              PageView.builder(
                controller: _pageController,
                itemCount: p.images.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) => Image.asset(
                  p.images[index],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.lowest,
                    alignment: Alignment.center,
                    child: Icon(p.icon, size: 72, color: p.accent.faded(.4)),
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
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.lowest.faded(.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      p.bannerLeft,
                      style: AppText.mono(11, w: FontWeight.w600, c: AppColors.secondary, ls: 1),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.high,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(p.bannerRight, style: AppText.mono(11, w: FontWeight.w600)),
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
    _pageController.animateToPage(
      nextIndex,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }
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
              Text(p.summary,
                  style: AppText.mono(12, w: FontWeight.w700, c: p.accent)),
            ],
          ),
          const SizedBox(height: 4),
          Text(p.description, style: AppText.inter(12, h: 1.5, c: AppColors.onVariant)),
        ],
      ),
    );
  }
}
