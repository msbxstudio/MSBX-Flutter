import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A navigation toolbar intended for modal surfaces, such as
/// dialogs and bottom sheets.
///
/// Arranges optional leading, title, and trailing widgets using
/// the ambient theme and directional layout conventions.
final class ModalToolbar extends StatelessWidget
    implements PreferredSizeWidget {
  /// Creates a modal toolbar with optional navigation elements,
  /// configurable spacing, and a preferred height.
  const new({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    this.padding,
    this.height = 48.0,
    this.spacing = 12.0,
  });

  /// Reports the preferred toolbar height to the enclosing layout
  /// without imposing explicit size constraints.
  @override
  Size get preferredSize => Size.fromHeight(height);

  /// The primary content displayed between the leading and
  /// trailing widgets, aligned toward the leading edge.
  ///
  /// Inherits the ambient [TextTheme.titleMedium] style, falling
  /// back to a font size of `18.0` when unavailable.
  final Widget? title;

  /// The widget displayed at the leading edge of the toolbar.
  ///
  /// Typically represents a navigation or dismissal action.
  final Widget? leading;

  /// The widget displayed at the trailing edge of the toolbar.
  ///
  /// Typically contains contextual actions or supplementary controls.
  final Widget? trailing;

  /// The insets applied around the toolbar's content.
  ///
  /// When `null`, no additional padding is applied.
  final EdgeInsetsGeometry? padding;

  /// The preferred vertical extent of the toolbar in logical pixels.
  ///
  /// Advertised through [preferredSize] rather than enforced
  /// during layout.
  final double height;

  /// The horizontal spacing in logical pixels between the title
  /// and the adjacent toolbar elements.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: NavigationToolbar(
        centerMiddle: false,

        leading: leading,
        trailing: trailing,

        middleSpacing: spacing,

        middle: title != null
            ? DefaultTextStyle(
                style:
                    Theme.of(context).textTheme.titleMedium ??
                    const TextStyle(fontSize: 18.0),
                child: title!,
              )
            : null,
      ),
    );
  }
}
