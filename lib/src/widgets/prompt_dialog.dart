import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Represents an action available in a [PromptDialog].
///
/// Each action defines the value returned when selected, the label displayed
/// to the user, and metadata that determines its visual treatment in
/// platform-specific dialogs.
final class PromptDialogAction<T> {
  /// Creates an action for a [PromptDialog].
  ///
  /// The [value] and [label] are required. By default, the action is neither
  /// the default action nor a destructive action.
  const PromptDialogAction({
    required this.value,
    required this.label,
    this.isDefault = false,
    this.isDestructive = false,
  });

  /// The value returned when this action is selected.
  ///
  /// This value is passed to the dialog's navigator when the action is
  /// activated.
  final T value;

  /// The text displayed to identify this action.
  final String label;

  /// Whether this action should be presented as the default action.
  ///
  /// On iOS, this typically emphasizes the action as the primary choice.
  /// In Material dialogs, the action's styling depends on the dialog
  /// implementation.
  final bool isDefault;

  /// Whether this action represents a destructive operation.
  ///
  /// On iOS, destructive actions are typically displayed using a red label.
  /// In Material dialogs, the action's styling depends on the dialog
  /// implementation.
  final bool isDestructive;
}

/// Displays an alert dialog using Material or Cupertino styling.
///
/// The dialog can display an optional [title], an optional [message], and a
/// list of [PromptDialogAction] options. Selecting an action closes the
/// dialog and returns its associated value through the navigator.
///
/// The standard constructor always uses Material styling. The adaptive
/// constructor uses a [CupertinoAlertDialog] on iOS and a Material
/// [AlertDialog] on other platforms.
final class PromptDialog<T> extends StatelessWidget {
  /// Creates an alert dialog that always uses Material styling.
  ///
  /// The [title] and [message] are optional, and [actions] defaults to an
  /// empty list.
  const PromptDialog({
    super.key,
    this.title,
    this.message,
    this.actions = const [],
  }) : _isAdaptive = false;

  /// Creates an alert dialog that adapts its styling to the current platform.
  ///
  /// Uses a [CupertinoAlertDialog] on iOS and a Material [AlertDialog] on
  /// other platforms.
  ///
  /// The [title] and [message] are optional, and [actions] defaults to an
  /// empty list.
  const PromptDialog.adaptive({
    super.key,
    this.title,
    this.message,
    this.actions = const [],
  }) : _isAdaptive = true;

  /// The title displayed at the top of the dialog.
  ///
  /// When `null`, the title section is omitted.
  final String? title;

  /// The explanatory message displayed in the dialog.
  ///
  /// When `null`, the message section is omitted.
  final String? message;

  /// The actions available to the user.
  ///
  /// Each action defines its return [PromptDialogAction.value], displayed
  /// label, and platform-specific styling metadata. Defaults to an empty
  /// list, in which case no actions are displayed.
  final List<PromptDialogAction<T>> actions;

  /// Whether the dialog should use platform-specific styling.
  ///
  /// When `true`, the dialog uses Cupertino styling on iOS and Material
  /// styling on other platforms. When `false`, Material styling is always
  /// used.
  ///
  /// This property is configured by the constructors and should not need to
  /// be set directly.
  final bool _isAdaptive;

  /// Builds the dialog using the configured platform-specific implementation.
  ///
  /// The adaptive implementation uses Cupertino styling only when the
  /// current platform is iOS. All other cases use Material styling.
  ///
  /// The [title] and [message] sections are omitted when their values are
  /// `null`. Each configured action is converted into a dialog action.
  @override
  Widget build(BuildContext context) {
    return Platform.isIOS && _isAdaptive
        ? CupertinoAlertDialog(
            title: title == null ? null : Text(title!),
            content: message == null ? null : Text(message!),
            actions: actions
                .map(
                  (e) => _buildAction(
                    context,
                    value: e.value,
                    label: e.label,
                    isDefault: e.isDefault,
                    isDestructive: e.isDestructive,
                  ),
                )
                .toList(),
          )
        : AlertDialog(
            title: title == null ? null : Text(title!),
            content: message == null ? null : Text(message!),
            actions: actions
                .map(
                  (e) => _buildAction(
                    context,
                    value: e.value,
                    label: e.label,
                    isDefault: e.isDefault,
                    isDestructive: e.isDestructive,
                  ),
                )
                .toList(),
          );
  }

  /// Builds an individual dialog action.
  ///
  /// Uses a [TextButton] when the dialog is adaptive and the current platform
  /// is iOS. In all other cases, a [CupertinoDialogAction] is used.
  ///
  /// The action closes the dialog through the navigator and returns [value].
  /// The [label] is displayed as the action's text, while [isDefault] and
  /// [isDestructive] determine its default and destructive styling.
  ///
  /// The [context] provides access to the current theme and navigator.
  /// The [value] and [label] define the action's result and displayed text.
  /// The [isDefault] and [isDestructive] parameters default to `false`.
  Widget _buildAction(
    BuildContext context, {
    required T value,
    required String label,
    bool isDefault = false,
    bool isDestructive = false,
  }) {
    final theme = Theme.of(context);
    final navigator = Navigator.of(context, rootNavigator: true);

    return Platform.isIOS && _isAdaptive
        ? CupertinoDialogAction(
            onPressed: () {
              navigator.pop(value);
            },

            isDefaultAction: isDefault,
            isDestructiveAction: isDestructive,

            child: Text(
              label,
              style: TextStyle(
                inherit: false,
                fontFamily: 'CupertinoSystemText',
                fontSize: 16.8,
                fontWeight: isDefault ? FontWeight.w600 : FontWeight.w400,
                textBaseline: TextBaseline.alphabetic,
                color: CupertinoDynamicColor.resolve(
                  isDestructive
                      ? CupertinoColors.systemRed
                      : theme.colorScheme.onPrimary,
                  context,
                ),
              ),
            ),
          )
        : TextButton(
            onPressed: () {
              navigator.pop(value);
            },

            style: theme.textButtonTheme.style?.copyWith(
              overlayColor: WidgetStateProperty.all(
                isDestructive
                    ? theme.colorScheme.errorContainer.withValues(alpha: 0.4)
                    : theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
              ),

              padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              ),
            ),

            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isDefault ? FontWeight.w600 : FontWeight.w400,
                color: isDestructive
                    ? theme.colorScheme.error
                    : theme.colorScheme.onPrimary,
              ),
            ),
          );
  }
}
