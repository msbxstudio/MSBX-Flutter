import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

final class FillScrollView extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    this.primary,
    this.reverse = false,
    this.padding = EdgeInsets.zero,
    this.direction = Axis.vertical,
  });

  /// ...
  final Widget child;

  /// ...
  final bool? primary;

  /// ...
  final bool reverse;

  /// ...
  final EdgeInsetsGeometry padding;

  final Axis direction;

  @override
  Widget build(BuildContext _) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),

      scrollDirection: direction,
      primary: primary,
      reverse: reverse,

      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(padding: padding, child: child),
        ),
      ],
    );
  }
}
