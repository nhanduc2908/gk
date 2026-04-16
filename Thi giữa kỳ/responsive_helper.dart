import 'package:flutter/material.dart';

class ResponsiveHelper {
  // Kiểm tra màn hình mobile
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  // Kiểm tra màn hình tablet
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600 &&
           MediaQuery.of(context).size.width < 1200;
  }

  // Kiểm tra màn hình desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  // Lấy kích thước màn hình
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return EdgeInsets.all(8);
    } else if (isTablet(context)) {
      return EdgeInsets.all(16);
    } else {
      return EdgeInsets.all(24);
    }
  }

  // Responsive font size
  static double getResponsiveFontSize(BuildContext context, double fontSize) {
    if (isMobile(context)) {
      return fontSize;
    } else if (isTablet(context)) {
      return fontSize * 1.2;
    } else {
      return fontSize * 1.4;
    }
  }
}