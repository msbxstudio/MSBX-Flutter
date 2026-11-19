import 'package:material_ui/material_ui.dart';

/// Returns a value based on the current theme's brightness.
///
/// Uses [Theme.of] to determine the active brightness:
/// - [light]: Returned when the theme uses [Brightness.light].
/// - [dark]: Returned when the theme uses [Brightness.dark].
///
/// The generic type [T] supports any value type, such as colors,
/// text styles, icons, or widgets.
///
/// Example:
/// ```dart
/// final color = themed(
///   context,
///   light: Colors.black,
///   dark: Colors.white,
/// );
/// ```
T themed<T>(BuildContext context, {required T light, required T dark}) {
  return Theme.of(context).brightness == Brightness.dark ? dark : light;
}
