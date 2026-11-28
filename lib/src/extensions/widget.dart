import 'package:material_ui/material_ui.dart';

/// Wraps a widget with common layout and keyboard-dismissal widgets.
extension WidgetExtensions on Widget {
  /// Dismisses focus when a tap reaches the surrounding [GestureDetector].
  ///
  /// Uses [context] to unfocus its scope, then unfocuses the primary focus.
  /// The translucent hit-test behavior also allows hits on targets behind it;
  /// child gesture recognizers still participate in gesture resolution.
  Widget dismissKeyboard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      behavior: HitTestBehavior.translucent,
      child: this,
    );
  }

  /// Wraps this widget in [Expanded] using [flex].
  ///
  /// Requires a compatible [Flex] ancestor, such as a [Row] or [Column].
  Widget expand({int flex = 1}) {
    return Expanded(flex: flex, child: this);
  }

  /// Wraps this widget in a [SizedBox] with optional [width] and [height].
  Widget sized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
  }

  /// Wraps this widget in a [Center].
  Widget centered({double? widthFactor, double? heightFactor}) {
    return Center(
      widthFactor: widthFactor,
      heightFactor: heightFactor,
      child: this,
    );
  }

  /// Wraps this widget in [Padding] using [margin] as the inner padding.
  ///
  /// Despite its name, [margin] does not introduce an outer-margin property.
  Widget padded(EdgeInsetsGeometry margin) {
    return Padding(padding: margin, child: this);
  }

  /// Wraps this widget in [Align] using [alignment].
  Widget aligned(
    AlignmentGeometry alignment, {
    double? widthFactor,
    double? heightFactor,
  }) {
    return Align(
      alignment: alignment,
      widthFactor: widthFactor,
      heightFactor: heightFactor,
      child: this,
    );
  }

  /// Wraps this widget in a [ConstrainedBox] with the supplied size limits.
  ///
  /// Defaults to zero minimums and unbounded maximums. Parent constraints still
  /// apply, and each minimum must be non-negative and no greater than its maximum.
  Widget constrained({
    double minWidth = 0.0,
    double maxWidth = double.infinity,
    double minHeight = 0.0,
    double maxHeight = double.infinity,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minWidth,
        maxWidth: maxWidth,
        minHeight: minHeight,
        maxHeight: maxHeight,
      ),
      child: this,
    );
  }
}
