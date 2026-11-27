import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/external_links.dart';
import '../data/portfolio_data.dart';
import '../widgets/pulse_dot.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return Container(
      width: double.infinity,
      color: AppColors.lowest,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1184),
          child: Column(
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                runSpacing: 16,
                spacing: 24,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const PulseDot(color: AppColors.tertiary, size: 10),
                          const SizedBox(width: 12),
                          Text(
                            'FLUTTER DEVELOPER',
                            style: AppText.mono(
                              12,
                              w: FontWeight.w600,
                              c: AppColors.tertiary,
                              ls: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Cross-platform applications for mobile, tablet, web, and kiosk.',
                        style: AppText.inter(13),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () =>
                        openExternalUrl(context, Profile.githubUrl),
                    icon: const Icon(Icons.terminal, size: 16),
                    label: Text(
                      Profile.github,
                      style: AppText.mono(11, w: FontWeight.w600),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.onVariant,
                    ),
                  ),
                ],
              ),
              const Divider(height: 40, color: AppColors.outlineVariant),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 24,
                runSpacing: 8,
                children: [
                  Text(
                    '© $year ${Profile.name.toUpperCase()} • FLUTTER / DART',
                    style: AppText.mono(11, w: FontWeight.w600),
                  ),
                  Text(
                    'BASED IN: ${Profile.location.toUpperCase()}',
                    style: AppText.mono(11, w: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
