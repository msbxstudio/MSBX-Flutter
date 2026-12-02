import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A dialog that displays custom content using Material or
/// platform-adaptive presentation.
final class ContentDialog extends StatelessWidget {
  /// Creates a dialog that uses Material presentation regardless
  /// of the underlying platform.
  const new({
    super.key,
    required this.builder,
    this.alignment,
    this.elevation,
  }) : _isAdaptive = false;

  /// Creates a dialog that adapts its presentation to the
  /// underlying platform.
  ///
  /// Uses [CupertinoAlertDialog] on iOS and [AlertDialog] on
  /// other platforms.
  const new adaptive({
    super.key,
    required this.builder,
    this.alignment,
    this.elevation,
  }) : _isAdaptive = true;

  /// Builds the content displayed within the dialog using
  /// the current build context.
  final WidgetBuilder builder;

  /// Determines the dialog's position within the available space.
  ///
  /// Applies only to Material presentation. When `null`, the
  /// default alignment resolution of [AlertDialog] is used.
  final AlignmentGeometry? alignment;

  /// Determines the Material dialog's elevation in logical pixels.
  ///
  /// Applies only to Material presentation. When `null`, the
  /// default elevation resolution of [AlertDialog] is used.
  final double? elevation;

  /// Whether the dialog uses Cupertino presentation on iOS.
  ///
  /// Enabled exclusively by [ContentDialog.adaptive].
  final bool _isAdaptive;

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS && _isAdaptive
        ? CupertinoAlertDialog(content: builder.call(context))
        : AlertDialog(
            content: builder.call(context),
            alignment: alignment,
            elevation: elevation,
          );
  }
}
