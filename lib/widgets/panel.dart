import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';

class Panel extends StatefulWidget {
  const Panel({
    super.key,
    required this.child,
    this.color = AppColors.low,
    this.radius = 16,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final Color color;
  final double radius;
  final EdgeInsets padding;

  @override
  State<Panel> createState() => _PanelState();
}

class _PanelState extends State<Panel> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: widget.padding,
        transform: Matrix4.translationValues(0, _isHovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: widget.color.faded(.8),
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(
            color: AppColors.secondary.withValues(alpha: _isHovered ? .2 : 0),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _isHovered ? .24 : .13),
              blurRadius: _isHovered ? 20 : 8,
              offset: Offset(0, _isHovered ? 8 : 2),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}
