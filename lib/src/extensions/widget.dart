import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Provides composable extensions for applying layout constraints,
/// alignment, visual transformations, and common interactions to widgets.
///
/// Each method wraps the underlying [Widget] in a corresponding
/// Flutter widget, enabling declarative method chaining.
extension WidgetExtensions on Widget {
  /// Dismisses the currently focused input when a tap is recognized.
  ///
  /// The [behavior] determines how the surrounding gesture detector
  /// participates in hit testing.
  Widget dismissKeyboard({
    HitTestBehavior behavior = HitTestBehavior.translucent,
  }) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      behavior: behavior,
      child: this,
    );
  }

  /// Allocates a proportional share of the available main-axis space
  /// within a [Flex] layout.
  ///
  /// The [flex] factor determines the allocation relative to other
  /// flexible children in the same layout.
  Widget expand([int flex = 1]) {
    return Expanded(flex: flex, child: this);
  }

  /// Requests explicit dimensions for the widget, subject to the
  /// constraints imposed by its parent.
  ///
  /// Unspecified dimensions remain governed by the surrounding layout.
  Widget sized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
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

  /// Positions the widget at the center of the available layout space.
  ///
  /// When specified, [widthFactor] and [heightFactor] determine the
  /// surrounding box dimensions relative to the child's size, subject
  /// to the incoming layout constraints.
  Widget centered({double? widthFactor, double? heightFactor}) {
    return Center(
      widthFactor: widthFactor,
      heightFactor: heightFactor,
      child: this,
    );
  }

  /// Insets the widget by the specified [padding], reducing the
  /// layout space available to its content.
  ///
  /// Directional padding is resolved using the ambient [Directionality].
  Widget padded(EdgeInsetsGeometry padding) {
    return Padding(padding: padding, child: this);
  }

  /// Positions the widget within the available layout space according
  /// to the specified [alignment].
  ///
  /// The optional [widthFactor] and [heightFactor] determine the
  /// surrounding box dimensions relative to the child's size, subject
  /// to the incoming layout constraints.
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

  /// Controls the widget's visibility without modifying its layout
  /// dimensions.
  ///
  /// The [opacity] must be between `0.0` (fully transparent) and
  /// `1.0` (fully opaque), inclusive.
  ///
  /// When [alwaysIncludeSemantics] is enabled, the child's semantics
  /// remain available even when it is fully transparent.
  ///
  /// Opacity does not prevent the widget from receiving pointer events.
  Widget opacified(double opacity, {bool alwaysIncludeSemantics = false}) {
    return Opacity(
      opacity: opacity,
      alwaysIncludeSemantics: alwaysIncludeSemantics,
      child: this,
    );
  }

  /// Rotates the widget clockwise by the specified [angle], expressed
  /// in radians, without affecting its layout dimensions.
  ///
  /// The transformation pivot is determined by [alignment] and the
  /// additional [origin] offset.
  ///
  /// When [transformHitTests] is enabled, hit testing follows the
  /// transformed coordinate space.
  Widget rotate(
    double angle, {
    Offset origin = Offset.zero,
    AlignmentGeometry? alignment = Alignment.center,
    bool transformHitTests = true,
  }) {
    return Transform.rotate(
      angle: angle,
      origin: origin,
      alignment: alignment,
      transformHitTests: transformHitTests,
      child: this,
    );
  }

  /// Displaces the widget by the specified [offset] in logical pixels
  /// without changing its position in the layout.
  ///
  /// When [transformHitTests] is enabled, hit testing follows the
  /// translated coordinate space.
  Widget translate(Offset offset, {bool transformHitTests = true}) {
    return Transform.translate(
      offset: offset,
      transformHitTests: transformHitTests,
      child: this,
    );
  }

  /// Applies a uniform scaling [factor] to both axes without affecting
  /// the widget's layout dimensions.
  ///
  /// A factor of `1.0` preserves the original size, while values
  /// between `0.0` and `1.0` reduce it and values greater than `1.0`
  /// enlarge it. Negative values also invert the corresponding
  /// coordinates.
  ///
  /// The transformation pivot is determined by [alignment] and the
  /// additional [origin] offset.
  ///
  /// When [transformHitTests] is enabled, hit testing follows the
  /// transformed coordinate space.
  Widget scale(
    double factor, {
    Offset origin = Offset.zero,
    AlignmentGeometry? alignment = Alignment.center,
    bool transformHitTests = true,
  }) {
    return Transform.scale(
      scale: factor,
      origin: origin,
      alignment: alignment,
      transformHitTests: transformHitTests,
      child: this,
    );
  }

  /// Applies independent scaling factors to the horizontal and
  /// vertical axes without affecting the widget's layout dimensions.
  ///
  /// The [scaleX] and [scaleY] factors control the horizontal and
  /// vertical dimensions, respectively. Different factors may alter
  /// the widget's visual proportions.
  ///
  /// The transformation pivot is determined by [alignment] and the
  /// additional [origin] offset.
  ///
  /// When [transformHitTests] is enabled, hit testing follows the
  /// transformed coordinate space.
  Widget scaleAxes({
    double scaleX = 1.0,
    double scaleY = 1.0,
    Offset origin = Offset.zero,
    AlignmentGeometry? alignment = Alignment.center,
    bool transformHitTests = true,
  }) {
    return Transform.scale(
      scaleX: scaleX,
      scaleY: scaleY,
      origin: origin,
      alignment: alignment,
      transformHitTests: transformHitTests,
      child: this,
    );
  }

  /// Mirrors the widget horizontally, vertically, or along both
  /// axes without affecting its layout dimensions.
  ///
  /// The [flipX] and [flipY] flags control horizontal and vertical
  /// reflection, respectively. When both are disabled, the
  /// transformation has no visual effect.
  ///
  /// The [origin] offsets the transformation pivot relative to
  /// the widget's center.
  ///
  /// When [transformHitTests] is enabled, hit testing follows the
  /// transformed coordinate space.
  Widget flip({
    bool flipX = false,
    bool flipY = false,
    Offset origin = Offset.zero,
    bool transformHitTests = true,
  }) {
    return Transform.flip(
      flipX: flipX,
      flipY: flipY,
      origin: origin,
      transformHitTests: transformHitTests,
      child: this,
    );
  }
}
