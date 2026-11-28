import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

final class ModalToolbar extends StatelessWidget
    implements PreferredSizeWidget {
  /// ...
  const ModalToolbar({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    this.padding,
    this.height = 48.0,
    this.spacing = 12.0,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  /// ...
  final Widget? title;

  final Widget? leading;

  final Widget? trailing;

  final EdgeInsetsGeometry? padding;

  final double height;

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
