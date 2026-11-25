import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

final class ModalToolbar extends StatelessWidget {
  /// ...
  const ModalToolbar({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
    this.padding,
    this.height = 48.0,
    this.spacing = 12.0,
  });

  /// ...
  final Widget title;

  final Widget? leading;

  final Widget? trailing;

  final EdgeInsetsGeometry? padding;

  final double height;

  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: spacing,

        children: [
          ?leading,

          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: DefaultTextStyle(
                style:
                    Theme.of(context).textTheme.titleMedium ??
                    TextStyle(fontSize: 18.0),
                child: title,
              ),
            ),
          ),

          ?trailing,
        ],
      ),
    );
  }
}
