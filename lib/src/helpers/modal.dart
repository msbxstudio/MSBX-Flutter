import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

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

/// Displays a modal bottom sheet using Cupertino or Material presentation.
///
/// When [adaptive] is enabled on iOS, the sheet is presented using
/// [showCupertinoModalPopup]. On other platforms, or when adaptive
/// presentation is disabled, it uses [showModalBottomSheet].
///
/// The sheet content is provided by [builder], which receives the build
/// context of the modal route.
///
/// The [dismissible] parameter controls whether the modal can be dismissed
/// by tapping outside its bounds. For the Material implementation, the sheet
/// is scroll-controlled, uses the root navigator, and clips its content to
/// rounded top corners.
///
/// The Cupertino implementation delegates the sheet presentation to
/// [showCupertinoModalPopup] without applying the Material-specific shape
/// or scroll-control settings.
///
/// Returns a future that completes with the value passed to the navigator
/// when the modal is dismissed.
///
/// Uses `dart:io` platform detection, which is unsupported on web even when
/// [adaptive] is false. The iOS container also reads [Theme.of] from [context].
Future<T?> showModalSheet<T>(
  BuildContext context, {
  required Widget Function(BuildContext) builder,
  bool dismissible = true,
  bool adaptive = true,
}) {
  // Use a Cupertino modal popup on iOS when adaptive presentation is enabled.
  return Platform.isIOS && adaptive
      ? showCupertinoModalPopup(
          context: context,
          barrierDismissible: dismissible,
          useRootNavigator: true,
          builder: (c) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24.0),
                ),
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              child: builder.call(c),
            );
          },
        )
      // Use a Material bottom sheet on other platforms or when adaptation is
      // disabled.
      : showModalBottomSheet(
          context: context,
          isDismissible: dismissible,
          isScrollControlled: true,
          useRootNavigator: true,
          // Clip the sheet content to its rounded top corners.
          clipBehavior: Clip.hardEdge,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
          ),
          // constraints: BoxConstraints(minHeight: height),
          builder: builder,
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
