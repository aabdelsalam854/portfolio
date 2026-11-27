import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../widgets/panel.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionHeader(
          kicker: 'FLUTTER TOOLKIT',
          subtitle: '/// TECHNOLOGIES & PRACTICES',
          title: 'Tools & Technologies',
          description:
              'Core technologies and practices used to build cross-platform applications and production POS systems.',
          color: AppColors.primary,
        ),
        ResponsiveGrid(
          columns: context.responsive(mobile: 1, tablet: 2, desktop: 4),
          gap: 16,
          children: [for (final c in skillCategories) SkillCard(c)],
        ),
      ],
    );
  }
}

class SkillCard extends StatelessWidget {
  const SkillCard(this.category, {super.key});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    final c = category;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.color.faded(.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(c.icon, color: c.color, size: 24),
              ),
              Flexible(
                child: Text(
                  c.badge,
                  style: AppText.mono(10, w: FontWeight.w700, c: c.color, ls: 1),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(c.title, style: AppText.inter(20, w: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(c.description, style: AppText.inter(13, c: AppColors.onVariant, h: 1.5)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final chip in c.chips) TagChip(chip, c.color, size: 11)],
          ),
        ],
      ),
    );
  }
}
