import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

final class ContentDialog extends StatelessWidget {
  ///
  const ContentDialog({
    super.key,
    required this.builder,
    this.alignment,
    this.elevation,
  }) : _isAdaptive = false;

  ///
  const ContentDialog.adaptive({
    super.key,
    required this.builder,
    this.alignment,
    this.elevation,
  }) : _isAdaptive = true;

  /// ...
  final WidgetBuilder builder;

  final AlignmentGeometry? alignment;

  final double? elevation;

  /// Whether to use the adaptive platform-specific implementation.
  ///
  /// Enabled only by [ContentDialog.adaptive].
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
