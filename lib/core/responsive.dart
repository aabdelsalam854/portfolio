import 'package:flutter/widgets.dart';

abstract final class Breakpoints {
  static const double tablet = 700;
  static const double desktop = 1000;
  static const double wideNav = 1200;
  static const double maxContentWidth = 1280;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isTablet => screenWidth >= Breakpoints.tablet;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;
  bool get showInlineNav => screenWidth >= Breakpoints.wideNav;

  /// Picks a value by screen size, falling back to the nearest smaller one.
  T responsive<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop) return desktop ?? tablet ?? mobile;
    if (isTablet) return tablet ?? mobile;
    return mobile;
  }
}
