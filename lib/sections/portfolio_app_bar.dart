import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../models/portfolio_models.dart';
import '../widgets/pulse_dot.dart';

class PortfolioAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PortfolioAppBar({super.key, required this.onNavigate});

  final ValueChanged<PortfolioSection> onNavigate;

  static const _height = 80.0;

  @override
  Size get preferredSize => const Size.fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: _height,
      backgroundColor: AppColors.surface.faded(.9),
      surfaceTintColor: Colors.transparent,
      titleSpacing: 20,
      title: const _Brand(),
      actions: [
        if (context.showInlineNav)
          for (final section in PortfolioSection.values)
            TextButton(
              onPressed: () => onNavigate(section),
              child: Text(
                section.label,
                style: AppText.inter(13, c: AppColors.onVariant),
              ),
            ),
        if (context.isTablet)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: OutlinedButton.icon(
              onPressed: () => onNavigate(PortfolioSection.contact),
              icon: const Icon(
                Icons.mail_outline,
                size: 16,
                color: AppColors.secondary,
              ),
              label: Text(
                'CONTACT',
                style: AppText.mono(
                  11,
                  w: FontWeight.w600,
                  c: AppColors.secondary,
                  ls: 1,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.low,
                side: BorderSide(color: AppColors.secondary.faded(.4)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        if (!context.showInlineNav)
          Builder(
            builder: (ctx) => IconButton(
              tooltip: 'Menu',
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(ctx).openEndDrawer(),
            ),
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.code, color: AppColors.onPrimary, size: 20),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: Profile.name,
                      style: AppText.mono(
                        11,
                        w: FontWeight.w700,
                        c: AppColors.primary,
                        ls: 1,
                      ),
                    ),
                    TextSpan(
                      text: ' // ',
                      style: AppText.mono(11, c: AppColors.outlineVariant),
                    ),
                    TextSpan(
                      text: Profile.role.toUpperCase(),
                      style: AppText.mono(
                        11,
                        w: FontWeight.w700,
                        c: AppColors.secondary,
                        ls: 1.5,
                      ),
                    ),
                  ],
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const PulseDot(color: AppColors.tertiary, size: 6),
                  const SizedBox(width: 6),
                  Text('Flutter / Dart / POS Systems', style: AppText.mono(11)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PortfolioDrawer extends StatelessWidget {
  const PortfolioDrawer({super.key, required this.onNavigate});

  final ValueChanged<PortfolioSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.low,
      child: SafeArea(
        child: ListView(
          children: [
            for (final section in PortfolioSection.values)
              ListTile(
                title: Text(section.label, style: AppText.inter(15)),
                onTap: () {
                  Navigator.pop(context);
                  onNavigate(section);
                },
              ),
          ],
        ),
      ),
    );
  }
}
