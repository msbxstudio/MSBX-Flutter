/// Defines width thresholds for responsive layouts.
///
/// Breakpoints are expressed in logical pixels and can be used to adapt
/// layouts to different screen sizes.
///
/// All thresholds are static. The implicit unnamed constructor creates an
/// instance without per-instance configuration; construction is not required.
final class Breakpoints {
  /// The width threshold for small layouts.
  static const double small = 600.0;

  /// The width threshold for medium layouts.
  static const double medium = 1024.0;

  /// The width threshold for large layouts.
  static const double large = 1440.0;
}
