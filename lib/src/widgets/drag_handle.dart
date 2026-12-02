import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A visual affordance indicating that a surface can be dragged.
///
/// Intended for draggable surfaces such as modal bottom sheets.
/// Does not implement gesture recognition or drag behavior itself.
final class DragHandle extends StatelessWidget {
  /// Creates a centered drag indicator with customizable dimensions,
  /// color, and surrounding spacing.
  const new({
    super.key,
    this.color,
    this.margin,
    this.width = 48.0,
    this.height = 4.0,
  });

  /// The fill color of the drag indicator.
  ///
  /// When `null`, defaults to the ambient [ColorScheme.onSurfaceVariant]
  /// with an opacity of `0.6`.
  final Color? color;

  /// The spacing surrounding the drag indicator.
  ///
  /// When `null`, defaults to 12.0 logical pixels of vertical spacing.
  final EdgeInsetsGeometry? margin;

  /// The preferred horizontal extent of the indicator in logical pixels,
  /// subject to the incoming layout constraints.
  final double width;

  /// The preferred vertical extent of the indicator in logical pixels,
  /// subject to the incoming layout constraints.
  final double height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin ?? const EdgeInsets.symmetric(vertical: 12.0),
      child: Center(
        child: Container(
          width: width,
          height: height,

          decoration: BoxDecoration(
            color:
                color ??
                Theme.of(context).colorScheme.onSurfaceVariant
                    .withValues(alpha: 0.6),
            borderRadius: const BorderRadius.all(Radius.circular(100.0)),
          ),
        ),
      ),
    );
  }
}
