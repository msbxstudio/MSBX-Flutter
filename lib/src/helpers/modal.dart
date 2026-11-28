import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'package:msbx/widgets.dart';

import 'snackbar.dart';

/// Displays a modal dialog using Material or Cupertino presentation.
///
/// When [adaptive] is enabled on iOS, the dialog is presented using
/// [showCupertinoDialog]. On other platforms, or when adaptive presentation
/// is disabled, it uses [showDialog].
///
/// The dialog content is provided by [builder], which receives the build
/// context of the dialog route.
///
/// The dialog can be dismissed by tapping outside its bounds when
/// [dismissible] is enabled.
///
/// Returns a future that completes with the value passed to the navigator
/// when the dialog is dismissed.
///
/// Requires a navigator and the inherited UI configuration used by the selected
/// presentation. Uses `dart:io` platform detection, which is unsupported on web,
/// including when [adaptive] is false because the platform check runs first.
Future<T?> showModalDialog<T>(
  BuildContext context, {
  required Widget Function(BuildContext context) builder,
  bool dismissible = true,
  bool adaptive = true,
}) {
  // Use a Cupertino dialog on iOS when adaptive presentation is enabled.
  return Platform.isIOS && adaptive
      ? showCupertinoDialog(
          context: context,
          barrierDismissible: dismissible,
          useRootNavigator: true,
          builder: builder,
        )
      // Use a Material dialog on other platforms or when adaptation is disabled.
      : showDialog(
          context: context,
          barrierDismissible: dismissible,
          useRootNavigator: true,
          builder: builder,
        );
}

/// Displays a scroll-controlled Material bottom sheet on all platforms.
///
/// Uses [showModalBottomSheet] with the root navigator. The [builder] receives
/// the modal route's build context and provides the sheet content, which is
/// wrapped in an acrylic surface and clipped using [borderRadius].
///
/// The [dismissible] parameter controls dismissal by tapping outside the sheet.
/// The [draggable] parameter controls vertical drag gestures, including
/// swipe-to-dismiss, and whether a custom [DragHandle] is displayed.
///
/// The deprecated [adaptive] parameter is ignored. Remove it from calls;
/// the sheet always uses Material presentation, including on iOS.
///
/// Reads [Theme.of] from the modal route's context to style the surface and
/// drag handle. This helper does not perform platform detection.
///
/// Returns a future that completes with the value passed to the navigator
/// when the sheet is dismissed.
Future<T?> showModalSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  BorderRadiusGeometry? borderRadius,
  EdgeInsetsGeometry? padding,
  EdgeInsetsGeometry? margin,
  BoxConstraints? constraints,
  BoxBorder? border,
  bool dismissible = true,
  bool draggable = true,
  @Deprecated(
    'This parameter has no effect. '
    'showModalSheet always uses Material presentation. '
    'Remove the adaptive argument.',
  )
  bool adaptive = false,
}) {
  Widget sheetBuilder(BuildContext c) {
    return Container(
      padding: padding ?? EdgeInsets.zero,
      margin: margin ?? EdgeInsets.zero,

      constraints: constraints,

      decoration: BoxDecoration(
        borderRadius:
            borderRadius ??
            const BorderRadius.vertical(top: Radius.circular(24.0)),

        border: border,
        color: Colors.transparent,
      ),

      child: ClipRRect(
        borderRadius:
            borderRadius ??
            const BorderRadius.vertical(top: Radius.circular(24.0)),

        child: Surface.acrylic(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [if (draggable) const DragHandle(), builder.call(c)],
          ),
        ),
      ),
    );
  }

  return showModalBottomSheet<T>(
    context: context,
    isDismissible: dismissible,
    enableDrag: draggable,

    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    elevation: 0.0,

    isScrollControlled: true,
    useRootNavigator: true,
    showDragHandle: false,

    builder: sheetBuilder,
  );
}

/// Displays a modal page using a native-style Cupertino sheet or a
/// full-height Material bottom sheet.
///
/// Before presenting the page, removes existing snackbar notifications
/// associated with the provided [context].
///
/// When [adaptive] is enabled on iOS, the page is presented using
/// [showCupertinoSheet], with nested navigation enabled and drag interaction
/// controlled by [draggable].
///
/// On other platforms, or when adaptive presentation is disabled, the page
/// is presented using [showModalBottomSheet]. The Material sheet is
/// scroll-controlled, uses the root navigator, and expands to 93% of the
/// current screen height. Its content is clipped to rounded top corners.
///
/// The [builder] callback provides the content displayed by the modal page.
///
/// The [draggable] parameter controls drag interaction in the Cupertino
/// implementation. In the Material implementation, it controls whether the
/// modal can be dismissed by tapping outside its bounds.
///
/// Returns a future that completes with the value passed to the navigator
/// when the modal page is dismissed.
///
/// Requires a [ScaffoldMessenger] ancestor for the initial snackbar removal.
/// Uses `dart:io` platform detection, which is unsupported on web even when
/// [adaptive] is false.
Future<T?> showModalPage<T>(
  BuildContext context, {
  required Widget Function(BuildContext) builder,
  bool draggable = true,
  bool adaptive = true,
}) {
  // Clear existing snackbar notifications before opening the modal.
  removeSnackbar(context);

  // Use a Cupertino sheet on iOS when adaptive presentation is enabled.
  return Platform.isIOS && adaptive
      ? showCupertinoSheet<T>(
          context: context,
          enableDrag: draggable,
          useNestedNavigation: true,
          // ignore: deprecated_member_use
          builder: builder,
        )
      // Use a Material bottom sheet on other platforms or when adaptation is
      // disabled.
      : showModalBottomSheet<T>(
          context: context,
          isDismissible: draggable,
          isScrollControlled: true,
          useRootNavigator: true,
          // Clip the modal content to its rounded top corners.
          clipBehavior: Clip.hardEdge,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
          ),
          // Expand the sheet to 93% of the current screen height.
          constraints: BoxConstraints.expand(
            height: MediaQuery.of(context).size.height * 0.93,
          ),
          // Build the content supplied by the caller.
          builder: builder,
        );
}
