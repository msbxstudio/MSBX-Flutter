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
/// Uses [MediaQuery.sizeOf] and mobile-first breakpoints:
/// - [sm]: Width < 600 (default, required).
/// - [md]: Width >= 600.
/// - [lg]: Width >= 1024.
/// - [xl]: Width >= 1440.
///
/// Optional breakpoints inherit the nearest smaller defined value.
/// The [sm] parameter guarantees a fallback for all screen sizes.
///
/// The generic type [T] supports any value type, such as dimensions,
/// padding, text styles, or widgets.
///
/// Example:
/// ```dart
/// final fontSize = responsive(
///   context,
///   sm: 14.0,
///   md: 16.0,
///   lg: 20.0,
/// );
/// ```
///
/// For responsiveness based on the available parent constraints
/// rather than the screen width, use [LayoutBuilder].
T responsive<T>(BuildContext context, {required T sm, T? md, T? lg, T? xl}) {
  final width = MediaQuery.sizeOf(context).width;

  if (width >= Breakpoints.large) {
    return xl ?? lg ?? md ?? sm;
  }

  if (width >= Breakpoints.medium) {
    return lg ?? md ?? sm;
  }

  if (width >= Breakpoints.small) {
    return md ?? sm;
  }

  return sm;
}
