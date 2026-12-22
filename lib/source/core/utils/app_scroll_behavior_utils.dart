import 'dart:ui';

import 'package:flutter/material.dart';

/// iOS-like scrolling everywhere: rubber-band bounce on every platform, and
/// mouse / trackpad drags allowed on web and desktop.
class AppScrollBehaviorUtils extends MaterialScrollBehavior {
  const AppScrollBehaviorUtils();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
