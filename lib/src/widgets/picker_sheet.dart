import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Represents an option displayed in a [PickerSheet].
///
/// Each item associates a typed [value] with a human-readable [label].
/// The [isSelected] property indicates whether the item should be selected
/// initially.
final class PickerSheetItem<T> {
  /// Creates a picker option with a required [value] and [label].
  ///
  /// The [isSelected] parameter defaults to `false`.
  const PickerSheetItem({
    required this.value,
    required this.label,
    this.isSelected = false,
  });

  /// The value associated with this option.
  ///
  /// This value is passed to the `onChanged` callback when the option is
  /// selected.
  final T value;

  /// The text displayed for this option.
  final String label;

  /// Whether this item is initially selected.
  ///
  /// Defaults to `false`. If multiple items are marked as selected,
  /// the first one in the list is used.
  final bool isSelected;
}

/// Displays a list of selectable options using a platform-specific picker.
///
/// On iOS, the adaptive constructor displays a [CupertinoPicker] with
/// vertically scrolling options. On other platforms, or when using the
/// default constructor, it displays a list of radio buttons.
///
/// The initially selected option is determined by the first item whose
/// [PickerSheetItem.isSelected] property is `true`. If no item is
/// selected, the first item is used.
///
/// The selected value is reported through [onChanged].
///
/// The [looping] property controls whether the iOS picker can scroll
/// continuously from the last item back to the first item.
final class PickerSheet<T> extends StatelessWidget {
  /// Creates a picker that uses the radio-button layout.
  ///
  /// The [onChanged] callback receives the value selected by the user.
  /// The [items] list must contain at least one option.
  ///
  /// The [looping] parameter is ignored by this constructor because the
  /// radio-button layout does not scroll.
  const PickerSheet({
    super.key,
    required this.onChanged,
    required this.items,
    this.looping = false,
  }) : _isAdaptive = false;

  /// Creates a picker that adapts its layout to the current platform.
  ///
  /// On iOS, displays a scrolling [CupertinoPicker]. On other platforms,
  /// displays a radio-button list.
  ///
  /// The [onChanged] callback receives the value selected by the user.
  /// The [items] list must contain at least one option.
  ///
  /// The [looping] parameter controls continuous scrolling on iOS.
  const PickerSheet.adaptive({
    super.key,
    required this.onChanged,
    required this.items,
    this.looping = false,
  }) : _isAdaptive = true;

  /// Callback invoked when the selected option changes.
  ///
  /// Receives the typed value associated with the selected item.
  final void Function(T) onChanged;

  /// The options displayed by the picker.
  ///
  /// The list must not be empty because the widget accesses the value of
  /// the initial item during its build process.
  final List<PickerSheetItem<T>> items;

  /// Whether the iOS picker scrolls continuously between the first and
  /// last options.
  ///
  /// This property affects only the [CupertinoPicker]. Defaults to `false`.
  final bool looping;

  /// Whether the picker should adapt to the current platform.
  ///
  /// When `true` on iOS, a [CupertinoPicker] is displayed. Otherwise,
  /// a radio-button list is used.
  final bool _isAdaptive;

  @override
  Widget build(BuildContext _) {
    final index = items.indexWhere((e) => e.isSelected);
    final initialIndex = index != -1 ? index : 0;

    if (Platform.isIOS && _isAdaptive) {
      final controller = FixedExtentScrollController(initialItem: initialIndex);

      return SizedBox(
        height: 108.0,

        child: CupertinoPicker(
          onSelectedItemChanged: (index) {
            final value = items[index].value;
            onChanged.call(value);
          },

          changeReportingBehavior: ChangeReportingBehavior.onScrollEnd,
          scrollController: controller,
          itemExtent: 48.0,
          looping: looping,

          children: items.map((e) => Center(child: Text(e.label))).toList(),
        ),
      );
    } else {
      var selectedValue = items[initialIndex].value;

      return StatefulBuilder(
        builder: (_, setState) {
          return RadioGroup<T>(
            groupValue: selectedValue,

            onChanged: (value) {
              if (value == null) return;

              setState(() => selectedValue = value);
              onChanged.call(value);
            },
            child: Column(
              children: items
                  .map(
                    (e) => RadioListTile<T>(
                      contentPadding: EdgeInsets.zero,
                      title: Text(e.label),
                      value: e.value,
                    ),
                  )
                  .toList(),
            ),
          );
        },
      );
    }
  }
}
