import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/responsive.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.kicker,
    required this.subtitle,
    required this.title,
    required this.description,
    required this.color,
  });

  final String kicker, subtitle, title, description;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: [
            Text(
              kicker,
              style: AppText.mono(11, w: FontWeight.w600, c: color, ls: 1.2),
            ),
            Text(
              subtitle,
              style: AppText.mono(12, c: AppColors.outlineVariant),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: AppText.inter(
            context.responsive(mobile: 28.0, tablet: 40.0),
            w: FontWeight.w700,
            ls: -1,
          ),
        ),
      ],
    );

    final body = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Text(
        description,
        style: AppText.inter(15, c: AppColors.onVariant, h: 1.6),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: context.isTablet
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: heading),
                const SizedBox(width: 24),
                body,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [heading, const SizedBox(height: 8), body],
            ),
    );
  }
}
