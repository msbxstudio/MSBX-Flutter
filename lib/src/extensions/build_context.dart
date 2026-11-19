import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/// Provides shortcuts to inherited UI data associated with a [BuildContext].
///
/// These getters delegate to the corresponding lookup, preserving its ancestor
/// requirements and fallback behavior. In particular, [media] and [messenger]
/// require [MediaQuery] and [ScaffoldMessenger] ancestors, respectively.
extension BuildContextExtensions on BuildContext {
  /// The [ThemeData] associated with the current build context.
  ///
  /// Provides access to the active theme configuration, including colors,
  /// typography, component styles, and other visual properties.
  ThemeData get theme => Theme.of(this);

  /// The [MediaQueryData] associated with the current build context.
  ///
  /// Provides information about the current media environment, including
  /// screen dimensions, device pixel ratio, text scaling, and system insets.
  MediaQueryData get media => MediaQuery.of(this);

  /// The [FlutterView] associated with the current build context.
  ///
  /// Provides access to view-specific information, such as physical
  /// dimensions, device pixel ratio, and display configuration.
  ///
  /// Unlike [media], this getter exposes the underlying Flutter view
  /// rather than the inherited media query data.
  FlutterView get view => View.of(this);

  /// The [ScaffoldMessengerState] associated with the current build context.
  ///
  /// Provides access to the nearest [ScaffoldMessenger] for displaying
  /// and managing [SnackBar] and [MaterialBanner] notifications.
  ///
  /// Useful for showing feedback messages without manually resolving
  /// the scaffold messenger.
  ScaffoldMessengerState get messenger => ScaffoldMessenger.of(this);
}
