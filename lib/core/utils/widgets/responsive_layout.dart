import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_breakpoints.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < AppBreakpoints.mobile) {
          return mobile;
        } else if (constraints.maxWidth < AppBreakpoints.tablet) {
          return tablet;
        } else {
          return desktop;
        }
      },
    );
  }
}
