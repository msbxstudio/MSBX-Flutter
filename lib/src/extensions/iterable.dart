import 'package:material_ui/material_ui.dart';

/// Builds widget lists by inserting separators or adding boundary widgets.
///
/// Methods return new lists without modifying the source iterable.
extension IterableExtensions<T extends Widget> on Iterable<T> {
  Iterable<MapEntry<int, Widget>> get _enumerate => toList().asMap().entries;

  /// Inserts [t] after each widget and removes the final generated entry.
  ///
  /// Returns an empty list for an empty source. When provided, [filterFn]
  /// receives each widget's zero-based index and decides whether to append [t].
  ///
  /// The final entry is removed unconditionally. If [filterFn] rejects the last
  /// index, the last source widget is removed instead of a separator. This is
  /// a current limitation; accepting the last index preserves that widget.
  List<Widget> divide(Widget t, {bool Function(int)? filterFn}) {
    return isEmpty
        ? []
        : (_enumerate
              .map((e) => [e.value, if (filterFn == null || filterFn(e.key)) t])
              .expand((i) => i)
              .toList()
            ..removeLast());
  }

  /// Adds [t] at both ends, including twice when the source is empty.
  List<Widget> around(Widget t) {
    return addToStart(t).addToEnd(t);
  }

  /// Returns a new list with [t] before the source widgets.
  List<Widget> addToStart(Widget t) {
    return _enumerate.map((e) => e.value).toList()..insert(0, t);
  }

  /// Returns a new list with [t] after the source widgets.
  List<Widget> addToEnd(Widget t) {
    return _enumerate.map((e) => e.value).toList()..add(t);
  }
}
