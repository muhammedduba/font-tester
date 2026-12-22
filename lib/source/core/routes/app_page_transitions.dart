import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_tap_origin_utils.dart';
import 'package:go_router/go_router.dart';

/// "Ink lens" page transition.
///
/// The new page grows out of the point the user touched, inside a soft
/// circular lens, as if a drop of ink spread across the paper. The page
/// underneath sinks back, dims and rounds its corners. Closing runs the same
/// film backwards into the same point.
CustomTransitionPage<T> inkLensPage<T>({
  required GoRouterState state,
  required Widget child,
}) {
  final origin = AppTapOriginUtils.lastTap;

  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.page,
    reverseTransitionDuration: AppMotion.pageReverse,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return _InkLensTransition(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        origin: origin,
        child: child,
      );
    },
  );
}

/// Soft fade + settle, used when the splash hands over to the first page.
CustomTransitionPage<T> dissolvePage<T>({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.slower,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final t = CurvedAnimation(parent: animation, curve: AppMotion.emphasized);
      return FadeTransition(
        opacity: t,
        child: ScaleTransition(
          scale: Tween(begin: 1.06, end: 1.0).animate(t),
          child: child,
        ),
      );
    },
  );
}

class _InkLensTransition extends StatelessWidget {
  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Offset? origin;
  final Widget child;

  const _InkLensTransition({
    required this.animation,
    required this.secondaryAnimation,
    required this.origin,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([animation, secondaryAnimation]),
      child: child,
      builder: (context, child) {
        final size = MediaQuery.sizeOf(context);
        final center = origin ?? Offset(size.width / 2, size.height * 0.8);

        /// Forward and backward use different curves so closing feels quicker.
        final forward = animation.status != AnimationStatus.reverse;
        final t = (forward ? AppMotion.emphasized : AppMotion.soft).transform(
          animation.value,
        );
        final behind = AppMotion.emphasized.transform(secondaryAnimation.value);

        /// Distance from the origin to the farthest corner.
        final maxRadius = [
          center,
          center - Offset(size.width, 0),
          center - Offset(0, size.height),
          center - Offset(size.width, size.height),
        ].map((o) => o.distance).reduce(math.max);

        Widget page = child!;

        /// This page being covered by a newer page.
        if (behind > 0) {
          page = Transform.scale(
            scale: 1 - 0.06 * behind,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32 * behind),
              child: Stack(
                fit: StackFit.passthrough,
                children: [
                  page,
                  IgnorePointer(
                    child: ColoredBox(
                      color: AppColorsTheme.ink.withValues(
                        alpha: 0.12 * behind,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        /// This page arriving through the lens.
        if (t < 1) {
          final radius = 24 + (maxRadius * 1.05) * t;
          page = ClipPath(
            clipper: _LensClipper(center: center, radius: radius),
            child: Transform.scale(
              scale: 1.06 - 0.06 * t,
              child: Opacity(
                opacity: const Interval(0, 0.35).transform(animation.value),
                child: page,
              ),
            ),
          );

          /// Blur the content while the lens is still small.
          final sigma = 8 * (1 - t);
          if (sigma > 0.3) {
            page = ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
              child: page,
            );
          }
        }

        return page;
      },
    );
  }
}

class _LensClipper extends CustomClipper<Path> {
  final Offset center;
  final double radius;

  _LensClipper({required this.center, required this.radius});

  @override
  Path getClip(Size size) {
    return Path()..addOval(Rect.fromCircle(center: center, radius: radius));
  }

  @override
  bool shouldReclip(covariant _LensClipper oldClipper) =>
      oldClipper.radius != radius || oldClipper.center != center;
}
