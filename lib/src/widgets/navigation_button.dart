import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lucide_flutter/lucide_flutter.dart';

/// Defines the behavior and default presentation of a navigation button.
enum _NavigationButtonType {
  /// Pops the current route using a backward navigation indicator.
  back,

  /// Pops the current route using a dismissal indicator.
  close,

  /// Delegates the action and visual representation to the caller.
  custom,
}

/// A themed navigation button that supports backward navigation,
/// route dismissal, and custom actions.
///
/// Predefined variants pop a route through [Navigator], optionally returning
/// a result of type [T]. They target the nearest navigator unless
/// [rootNavigator] is enabled. Custom variants delegate their behavior to
/// the supplied callback.
final class NavigationButton<T extends Object> extends StatelessWidget {
  /// Creates a navigation button with caller-defined content and behavior.
  ///
  /// The button is disabled when [onPressed] is null.
  const new({
    super.key,
    required this.onPressed,
    required this.child,
    this.result,
    this.tooltip,
    this.style,
    this.rootNavigator = false,
  }) : _type = _NavigationButtonType.custom;

  /// Creates a button that pops the current route using a leading chevron.
  const new back({
    super.key,
    this.result,
    this.tooltip,
    this.style,
    this.rootNavigator = false,
  }) : onPressed = null,
       child = const Icon(LucideIcons.chevronLeft),
       _type = _NavigationButtonType.back;

  /// Creates a button that dismisses the current route using a close icon.
  const new close({
    super.key,
    this.result,
    this.tooltip,
    this.style,
    this.rootNavigator = false,
  }) : onPressed = null,
       child = const Icon(LucideIcons.x),
       _type = _NavigationButtonType.close;

  /// The callback invoked when a custom button is pressed.
  ///
  /// Predefined navigation variants manage their own actions independently.
  final VoidCallback? onPressed;

  /// The visual content displayed within the button.
  final Widget child;

  /// The optional value passed to the navigator when popping the current route.
  ///
  /// This value is not used by custom navigation actions.
  final T? result;

  /// The message displayed by the button's tooltip.
  ///
  /// When null, the back and close variants use the English labels `'Back'`
  /// and `'Close'`, respectively. Custom variants use an empty message.
  /// Supply a translated message to localize the tooltip.
  final String? tooltip;

  /// Overrides the default visual properties of the button.
  ///
  /// Non-null properties take precedence over the inherited button style,
  /// while unspecified properties retain their default values.
  final ButtonStyle? style;

  /// Whether predefined navigation actions target the root navigator.
  ///
  /// When false, the nearest enclosing [Navigator] is used instead.
  /// This property has no effect on custom navigation actions.
  final bool rootNavigator;

  /// Determines the button's action and fallback tooltip.
  final _NavigationButtonType _type;

  /// Builds the button using the inherited theme, configured tooltip,
  /// and action associated with the selected navigation variant.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Tooltip(
      message:
          tooltip ??
          switch (_type) {
            _NavigationButtonType.back => 'Back',
            _NavigationButtonType.close => 'Close',
            _ => '',
          },

      child: IconButton(
        onPressed: switch (_type) {
          _NavigationButtonType.custom => onPressed,
          _ => () {
            Navigator.of(context, rootNavigator: rootNavigator).pop<T>(result);
          },
        },

        style: (theme.iconButtonTheme.style ?? const ButtonStyle())
            .copyWith(
              backgroundColor: WidgetStateProperty.all(
                theme.colorScheme.secondaryContainer.withValues(alpha: 0.2),
              ),
            )
            .merge(style),

        icon: Theme(
          data: theme.copyWith(
            iconTheme: IconThemeData(
              color: theme.colorScheme.onSecondaryContainer,
              size: 24.0,
            ),
          ),

          child: child,
        ),
      ),
    );
  }
}
