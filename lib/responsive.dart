import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileScreen;
  final Widget tabletScreen;
  final Widget desktopScreen;

  const ResponsiveLayout({
    super.key,
    required this.mobileScreen,
    required this.tabletScreen,
    required this.desktopScreen,
  });

  static bool isMobileScreen(BuildContext context) {
    return MediaQuery.of(context).size.width < 1200;
  }

  static bool isTabletScreen(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200 && MediaQuery.of(context).size.width < 1400;
  }

  static bool isDesktopScreen(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1400;
  }

  @override
  Widget build(BuildContext context) {
    if (isDesktopScreen(context)) {
      return desktopScreen;
    } else if (isTabletScreen(context)) {
      return tabletScreen;
    } else {
      return mobileScreen;
    }
  }
}
