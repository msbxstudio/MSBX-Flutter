import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A page that disables navigation transitions.
///
/// Both forward and reverse transitions have zero duration, allowing
/// the page to appear and disappear immediately.
final class _NoTransitionPage<T> extends Page<T> {
  /// Creates a page without navigation transitions.
  const _NoTransitionPage({
    required this.child,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  /// The widget displayed by this page.
  final Widget child;

  /// Creates a route without forward or reverse transition animations.
  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return child;
      },
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    );
  }
}

/// Creates a navigation page using platform-specific transitions.
///
/// When [transition] is enabled, returns a [CupertinoPage] on iOS or a
/// [MaterialPage] on other platforms. When disabled, returns a
/// [_NoTransitionPage] without a page transition.
///
/// The [child] widget defines the content displayed by the page.
///
/// The [transition] parameter determines whether to use the platform-specific
/// page implementation or disable transitions entirely. Defaults to `true`.
///
/// Returns a [Page] configured with the selected transition behavior.
///
/// Platform detection uses `dart:io` and is unsupported on web when [transition]
/// is true. With transitions disabled, no platform lookup is performed.
Page<T> pageOf<T>(Widget child, {bool transition = true}) {
  return transition
      ? Platform.isIOS
            ? CupertinoPage<T>(child: child)
            : MaterialPage<T>(child: child)
      : _NoTransitionPage<T>(child: child);
}
