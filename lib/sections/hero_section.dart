import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/external_links.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../widgets/panel.dart';
import '../widgets/pulse_dot.dart';
import '../widgets/responsive_grid.dart';
import 'phone_mockup.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onContactTap,
    required this.onProjectsTap,
  });

  final VoidCallback onContactTap;
  final VoidCallback onProjectsTap;

  @override
  Widget build(BuildContext context) {
    final content = _HeroContent(
      onContactTap: onContactTap,
      onProjectsTap: onProjectsTap,
    );

    if (context.isDesktop) {
      return Row(
        children: [
          Expanded(flex: 7, child: content),
          const SizedBox(width: 40),
          const Expanded(flex: 5, child: Center(child: PhoneMockup())),
        ],
      );
    }
    return Column(children: [content, const SizedBox(height: 40), const PhoneMockup()]);
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({required this.onContactTap, required this.onProjectsTap});

  final VoidCallback onContactTap;
  final VoidCallback onProjectsTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      
      children: [
        const _AvailabilityBadge(),
        const SizedBox(height: 24),
        const _Headline(),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 672),
          child: Text(
            'Flutter Developer with 2+ years of experience building cross-platform applications for mobile, tablet, web, and kiosk. Focused on offline-first systems, real-time WebSocket communication, payment integrations, thermal printing, and enterprise POS solutions.',
            style: AppText.inter(18, c: AppColors.onVariant, h: 1.6),
          ),
        ),
        const SizedBox(height: 24),
        _Actions(onContactTap: onContactTap, onProjectsTap: onProjectsTap),
        const SizedBox(height: 24),
        ResponsiveGrid(
          columns: context.isTablet ? 4 : 2,
          gap: 7,
          children: [for (final stat in heroStats) _StatCard(stat)],
        ),
      ],
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.high.faded(.7),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PulseDot(color: AppColors.secondary),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              'FLUTTER DEVELOPER • CROSS-PLATFORM APPLICATIONS',
              style: AppText.mono(11, w: FontWeight.w600, c: AppColors.secondary, ls: 1),
            ),
          ),
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline();

  @override
  Widget build(BuildContext context) {
    final size = context.isDesktop ? 56.0 : 36.0;
    TextStyle style([Color c = AppColors.onSurface]) =>
        AppText.inter(size, w: FontWeight.w800, c: c, h: 1.15, ls: -1.5);

    return Text.rich(
      TextSpan(
        style: style(),
        children: [
          const TextSpan(text: 'Building Cross-Platform '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: AnimatedTextKit(
              isRepeatingAnimation: true,
              pause: const Duration(milliseconds: 900),
              animatedTexts: [
                ColorizeAnimatedText(
                  'Flutter',
                  textStyle: style(),
                  colors: const [
                    AppColors.primary,
                    AppColors.secondary,
                    AppColors.tertiary,
                    AppColors.primary,
                  ],
                  speed: const Duration(milliseconds: 700),
                ),
              ],
            ),
          ),
          const TextSpan(text: ' Applications That Work Everywhere.'),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.onContactTap, required this.onProjectsTap});

  final VoidCallback onContactTap;
  final VoidCallback onProjectsTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));

    return Wrap(
      spacing: 16,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: onContactTap,
          icon: const Icon(Icons.mail_outline, size: 20),
          label: Text('Contact Me',
              style: AppText.inter(15, w: FontWeight.w600, c: AppColors.onPrimary)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryContainer,
            foregroundColor: AppColors.onPrimary,
            elevation: 8,
            shadowColor: AppColors.primaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: shape,
          ),
        ),
        ElevatedButton.icon(
          onPressed: onProjectsTap,
          icon: const Icon(Icons.work_outline, size: 20, color: AppColors.secondary),
          label: Text('View Projects', style: AppText.inter(15, w: FontWeight.w500)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.high,
            foregroundColor: AppColors.onSurface,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            shape: shape,
          ),
        ),
        TextButton.icon(
          onPressed: () => openExternalUrl(context, Profile.githubUrl),
          icon: const Icon(Icons.terminal, size: 18),
          label: Text(Profile.github, style: AppText.mono(12)),
          style: TextButton.styleFrom(foregroundColor: AppColors.onVariant),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.stat);

  final HeroStat stat;

  @override
  Widget build(BuildContext context) {
    return Panel(
      padding: const EdgeInsets.all(16),
      radius: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(stat.label,
              style: AppText.mono(11, w: FontWeight.w600, c: stat.labelColor, ls: 1)),
          Text(stat.value, style: AppText.inter(26, w: FontWeight.w700, ls: -.5)),
          Row(
            children: [
              Icon(stat.icon, size: 12, color: stat.captionColor),
              const SizedBox(width: 4),
              Flexible(
                child: Text(stat.caption, style: AppText.mono(11, c: stat.captionColor)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
