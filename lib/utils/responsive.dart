import 'package:flutter/material.dart';

/// Responsive design utility class for adaptive layouts
class Responsive {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1200;

  /// Get current screen size type
  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) return ScreenSize.mobile;
    if (width < tabletBreakpoint) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  /// Check if device is mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= mobileBreakpoint &&
        MediaQuery.of(context).size.width < tabletBreakpoint;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }

  /// Get responsive padding based on screen size
  static EdgeInsets getPadding(BuildContext context) {
    final size = getScreenSize(context);
    switch (size) {
      case ScreenSize.mobile:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
      case ScreenSize.tablet:
        return const EdgeInsets.symmetric(horizontal: 40, vertical: 24);
      case ScreenSize.desktop:
        return const EdgeInsets.symmetric(horizontal: 80, vertical: 32);
    }
  }

  /// Get responsive font size
  static double getResponsiveFontSize(BuildContext context,
      {required double mobile,
      required double tablet,
      required double desktop}) {
    final size = getScreenSize(context);
    switch (size) {
      case ScreenSize.mobile:
        return mobile;
      case ScreenSize.tablet:
        return tablet;
      case ScreenSize.desktop:
        return desktop;
    }
  }

  /// Get responsive width
  static double getResponsiveWidth(BuildContext context,
      {required double mobileWidth,
      required double tabletWidth,
      required double desktopWidth}) {
    final size = getScreenSize(context);
    switch (size) {
      case ScreenSize.mobile:
        return mobileWidth;
      case ScreenSize.tablet:
        return tabletWidth;
      case ScreenSize.desktop:
        return desktopWidth;
    }
  }

  /// Get responsive grid crossAxisCount
  static int getGridCrossAxisCount(BuildContext context) {
    final size = getScreenSize(context);
    switch (size) {
      case ScreenSize.mobile:
        return 1;
      case ScreenSize.tablet:
        return 2;
      case ScreenSize.desktop:
        return 3;
    }
  }

  /// Get responsive spacing
  static double getSpacing(BuildContext context) {
    final size = getScreenSize(context);
    switch (size) {
      case ScreenSize.mobile:
        return 16;
      case ScreenSize.tablet:
        return 24;
      case ScreenSize.desktop:
        return 32;
    }
  }
}

enum ScreenSize { mobile, tablet, desktop }
