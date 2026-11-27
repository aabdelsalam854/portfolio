import 'package:material_ui/material_ui.dart';

import '../core/responsive.dart';

/// Centers content, caps its width and applies responsive page padding.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.verticalPadding = 40,
  });

  final Widget child;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: Breakpoints.maxContentWidth,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.responsive(
              mobile: 20.0,
              tablet: 24.0,
              desktop: 48.0,
            ),
            vertical: verticalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}
