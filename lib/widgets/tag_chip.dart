import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';

class TagChip extends StatelessWidget {
  const TagChip(this.text, this.color, {super.key, this.size = 12});

  final String text;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.high,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(text, style: AppText.mono(size, c: color)),
    );
  }
}
