import 'package:material_ui/material_ui.dart';

/// Hides the currently displayed [SnackBar] with an exit animation.
///
/// Does nothing if there is no active [SnackBar].
/// Requires a [ScaffoldMessenger] ancestor.
void hideSnackbar(BuildContext context) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
}

/// Removes the currently displayed [SnackBar] immediately.
///
/// Unlike [hideSnackbar], this method removes the [SnackBar] without
/// displaying its exit animation.
///
/// Does nothing if there is no active [SnackBar].
/// Requires a [ScaffoldMessenger] ancestor.
void removeSnackbar(BuildContext context) {
  ScaffoldMessenger.of(context).removeCurrentSnackBar();
}

/// Displays a customized [SnackBar] using the nearest [ScaffoldMessenger].
///
/// Any currently visible [SnackBar] is hidden before displaying the new one.
///
/// The [message] is displayed as the main content of the notification.
/// Set [loading] to `true` to display an adaptive progress indicator.
/// Set [closable] to `true` to provide a dismiss button.
///
/// The [behavior] controls how the [SnackBar] is positioned. Floating
/// snackbars receive a rounded appearance automatically.
///
/// The [duration] determines how long the [SnackBar] remains visible,
/// expressed in seconds.
/// Requires a [ScaffoldMessenger] ancestor and the `material_ui` theme.
/// The close button uses [Icons.close]; the consuming app must provide the
/// Material Icons font because this package does not bundle it automatically.
///
/// Example:
///
/// ```dart
/// showSnackbar(
///   context,
///   'Changes saved successfully.',
/// );
/// ```
///
/// A loading notification can be displayed with:
///
/// ```dart
/// showSnackbar(
///   context,
///   'Saving changes...',
///   loading: true,
///   closable: false,
/// );
/// ```
void showSnackbar(
  BuildContext context,
  String message, {
  SnackBarBehavior behavior = SnackBarBehavior.fixed,
  bool loading = false,
  bool closable = true,
  int duration = 4,
}) {
  final messenger = ScaffoldMessenger.of(context);
  final theme = Theme.of(context);

  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      shape: behavior == SnackBarBehavior.floating
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.0),
              side: BorderSide.none,
            )
          : null,
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 12.0,
      ).copyWith(left: 24.0),
      behavior: behavior,
      elevation: 2.0,
      content: Row(
        spacing: 8.0,
        children: [
          if (loading)
            const SizedBox(
              width: 24.0,
              height: 24.0,
              child: CircularProgressIndicator.adaptive(),
            ),
          Expanded(child: Text(message, softWrap: true, maxLines: null)),
          if (closable)
            IconButton(
              onPressed: messenger.hideCurrentSnackBar,
              padding: const EdgeInsets.all(4.0),
              alignment: Alignment.center,
              style: theme.iconButtonTheme.style?.copyWith(
                minimumSize: WidgetStateProperty.all(const Size(28.0, 28.0)),
                fixedSize: WidgetStateProperty.all(const Size(28.0, 28.0)),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const Icon(Icons.close, size: 20.0, color: Colors.grey),
            ),
        ],
      ),
      duration: Duration(seconds: duration),
    ),
  );
}
