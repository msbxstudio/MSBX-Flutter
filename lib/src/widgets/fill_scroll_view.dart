import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A scrollable container that fills the available viewport when
/// its content is smaller than the available space.
///
/// Allows content to extend beyond the viewport and accepts scroll
/// gestures even when there is insufficient content to scroll.
///
/// Intended for layouts that require a minimum viewport-sized
/// content area without restricting larger content.
final class FillScrollView extends StatelessWidget {
  /// Creates a scrollable viewport that accommodates its content
  /// while filling the remaining space along the scroll axis.
  const new({
    super.key,
    required this.child,
    this.primary,
    this.reverse = false,
    this.padding = EdgeInsets.zero,
    this.direction = Axis.vertical,
  });

  /// The content displayed within the scrollable viewport.
  ///
  /// Expands to fill the remaining viewport space when its extent
  /// is smaller than the available space along the scroll axis.
  final Widget child;

  /// Whether the scroll view is associated with the ambient
  /// [PrimaryScrollController].
  ///
  /// When `null`, inheritance is determined by the default
  /// behavior of [ScrollView].
  final bool? primary;

  /// Whether scrolling proceeds in the opposite direction to
  /// the natural reading direction along the scroll axis.
  final bool reverse;

  /// The insets applied around the content within the scrollable area.
  ///
  /// Contributes to the overall extent of the content rather than
  /// reducing the viewport itself.
  final EdgeInsetsGeometry padding;

  /// The axis along which the viewport scrolls and its content
  /// fills the remaining space.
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
