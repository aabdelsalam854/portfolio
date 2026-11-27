import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/external_links.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../widgets/panel.dart';
import '../widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionHeader(
          kicker: 'PROFESSIONAL EXPERIENCE',
          subtitle: '/// FLUTTER DEVELOPMENT',
          title: 'Experience',
          description:
              'Contributed to a Flutter chalet and farm booking application serving users across Jordan.',
          color: AppColors.secondary,
        ),
        for (final job in jobs)
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: JobCard(job),
          ),
      ],
    );
  }
}

class JobCard extends StatelessWidget {
  const JobCard(this.job, {super.key});

  final Job job;

  @override
  Widget build(BuildContext context) {
    final j = job;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            spacing: 12,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: j.color.faded(.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      j.initials,
                      style: AppText.inter(16, w: FontWeight.w700, c: j.color),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(j.role, style: AppText.inter(20, w: FontWeight.w700)),
                        Text(j.project, style: AppText.mono(12, c: AppColors.secondary)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(j.description, style: AppText.inter(15, c: AppColors.onVariant, h: 1.6)),
          const SizedBox(height: 16),
          Text('KEY CONTRIBUTIONS',
              style: AppText.mono(11, w: FontWeight.w600, c: AppColors.secondary, ls: 1)),
          const SizedBox(height: 8),
          for (final highlight in j.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: 16, color: AppColors.tertiary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(highlight,
                        style: AppText.inter(14, c: AppColors.onVariant, h: 1.5)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          TextButton.icon(
            onPressed: () => openExternalUrl(context, j.link.url),
            icon: const Icon(Icons.open_in_new, size: 14),
            label: Text('Open on ${j.link.label}',
                style: AppText.mono(11, w: FontWeight.w600)),
            style: TextButton.styleFrom(foregroundColor: AppColors.secondary),
          ),
        ],
      ),
    );
  }
}
