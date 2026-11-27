import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../widgets/pulse_dot.dart';

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 360),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.lowest,
          borderRadius: BorderRadius.circular(48),
          boxShadow: [
            BoxShadow(color: AppColors.secondary.faded(.18), blurRadius: 36),
          ],
        ),
        child: Container(
          height: 580,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.low,
            borderRadius: BorderRadius.circular(37),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _StatusBar(),
              const Expanded(child: _ScreenBody()),
              Padding(
                padding: const EdgeInsets.only(bottom: 8, top: 4),
                child: Container(
                  width: 128,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.onSurface.faded(.4),
                    borderRadius: BorderRadius.circular(99),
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

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    const icon = AppColors.onVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('09:41', style: AppText.mono(10)),
          Container(
            width: 80,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.highest,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const PulseDot(color: AppColors.secondary),
                const SizedBox(width: 4),
                Text('POS', style: AppText.mono(9, c: AppColors.secondary)),
              ],
            ),
          ),
          const Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 14, color: icon),
              Icon(Icons.wifi, size: 14, color: icon),
              Icon(Icons.battery_charging_full, size: 14, color: icon),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScreenBody extends StatelessWidget {
  const _ScreenBody();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AppHeader(),
          const SizedBox(height: 16),
          _panel(
            AppColors.high.faded(.9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.cloud_done_outlined,
                      size: 16,
                      color: AppColors.tertiary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'OFFLINE-FIRST',
                      style: AppText.mono(
                        10,
                        w: FontWeight.w700,
                        c: AppColors.tertiary,
                        ls: .8,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Keep working while offline.', style: AppText.inter(13)),
                const SizedBox(height: 4),
                Text(
                  'Changes sync when connection returns.',
                  style: AppText.inter(11, c: AppColors.onVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _panel(
            AppColors.lowest,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.sync_alt,
                      size: 16,
                      color: AppColors.secondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'MASTER–CLIENT POS',
                      style: AppText.mono(
                        10,
                        w: FontWeight.w700,
                        c: AppColors.secondary,
                        ls: .5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Live device communication', style: AppText.inter(13)),
                const SizedBox(height: 4),
                Text(
                  'Shelf • WebSocket',
                  style: AppText.mono(10, c: AppColors.outline),
                ),
              ],
            ),
            fullWidth: true,
          ),
          const SizedBox(height: 12),
          _panel(
            AppColors.high,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RESTAURANT OPERATIONS',
                  style: AppText.mono(
                    10,
                    w: FontWeight.w700,
                    c: AppColors.onVariant,
                  ),
                ),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _FeatureChip('Orders', Icons.receipt_long),
                    _FeatureChip('Tables', Icons.table_restaurant),
                    _FeatureChip('Delivery', Icons.delivery_dining),
                    _FeatureChip('Reports', Icons.bar_chart),
                  ],
                ),
              ],
            ),
            fullWidth: true,
          ),
          const Spacer(),
          _panel(
            AppColors.high,
            Row(
              children: [
                const Icon(
                  Icons.point_of_sale,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'NearPay • Thermal printing',
                    style: AppText.inter(11, w: FontWeight.w500),
                  ),
                ),
                Text(
                  'ZATCA',
                  style: AppText.mono(
                    10,
                    w: FontWeight.w700,
                    c: AppColors.tertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel(Color color, Widget child, {bool fullWidth = false}) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip(this.label, this.icon);

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.lowest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.secondary),
          const SizedBox(width: 5),
          Text(label, style: AppText.inter(11)),
        ],
      ),
    );
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(9),
          ),
          child: const Icon(
            Icons.storefront,
            size: 19,
            color: AppColors.onPrimary,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Themar Cashier',
                style: AppText.inter(13, w: FontWeight.w600),
              ),
              Text(
                'Restaurant POS',
                style: AppText.mono(10, c: AppColors.secondary),
              ),
            ],
          ),
        ),
        const Icon(Icons.more_horiz, size: 20, color: AppColors.onVariant),
      ],
    );
  }
}
