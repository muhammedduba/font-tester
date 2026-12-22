import 'package:flutter/widgets.dart';

/// Remembers where the user last touched the screen.
///
/// Page transitions grow out of this point, so every page opens from the
/// finger that asked for it and closes back into it.
abstract class AppTapOriginUtils {
  static Offset? _lastTap;

  /// Last pointer down position in global coordinates.
  static Offset? get lastTap => _lastTap;

  static void record(Offset position) => _lastTap = position;

  /// Wraps the app so every pointer down is recorded.
  static Widget tracker({required Widget child}) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (event) => record(event.position),
      child: child,
    );
  }
}
