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

/// Gradient banner. Swap the gradient for `Image.network(...)` when you have screenshots.
class _Banner extends StatelessWidget {
  const _Banner(this.p);

  final Project p;

  @override
  Widget build(BuildContext context) {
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
