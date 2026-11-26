import 'package:material_ui/material_ui.dart';

import '../config/breakpoints.dart';

/// Returns a size proportional to the screen's shortest side.
///
/// Multiplies the shortest screen dimension by [scale], ensuring
/// consistent scaling across portrait and landscape orientations.
///
/// The default [scale] is 0.35 (35% of the shortest side).
///
/// Example:
/// ```dart
/// final size = scaledSize(context, scale: 0.2);
/// ```
double scaledSize(BuildContext context, {double scale = 0.35}) {
  final shortestSide = MediaQuery.of(context).size.shortestSide;
  return shortestSide * scale;
}

/// Returns a value based on the current screen width.
///
/// Uses [MediaQuery.sizeOf] and the following breakpoints:
/// - [sm]: Width < 600.
/// - [md]: Width >= 600 and < 1024.
/// - [lg]: Width >= 1024 and < 1440.
/// - [xl]: Width >= 1440.
///
/// Returns [fallback] when no value is provided for the
/// matching breakpoint.
T responsive<T>(
  BuildContext context, {
  required T fallback,
  T? sm,
  T? md,
  T? lg,
  T? xl,
}) {
  final width = MediaQuery.sizeOf(context).width;

  if (width >= Breakpoints.large) {
    return xl ?? fallback;
  }

  if (width >= Breakpoints.medium) {
    return lg ?? fallback;
  }

  if (width >= Breakpoints.small) {
    return md ?? fallback;
  }

  return sm ?? fallback;
}
