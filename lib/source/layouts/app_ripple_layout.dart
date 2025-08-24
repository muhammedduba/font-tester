import 'package:flutter/material.dart';

class AppRippleLayout extends StatelessWidget {
  final void Function()? onTap;
  final void Function()? onLongPress;
  final Widget child;
  final double? radius;
  final BorderRadius? borderRadius;
  final Color? splashColor;
  final Color? overLayColor;

  const AppRippleLayout({
    super.key,
    this.onTap,
    this.onLongPress,
    required this.child,
    this.radius = 24,
    this.borderRadius,
    this.splashColor,
    this.overLayColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        overlayColor: WidgetStatePropertyAll(overLayColor),
        splashColor: splashColor,
        radius: radius,
        borderRadius:
            borderRadius ?? BorderRadius.all(Radius.circular(radius ?? 0)),
        onTap: onTap,
        onLongPress: onLongPress,
        child: child,
      ),
    );
  }
}
