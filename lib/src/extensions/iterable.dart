import 'package:material_ui/material_ui.dart';

extension IterableExtensions<T extends Widget> on Iterable<T> {
  Iterable<MapEntry<int, Widget>> get _enumerate => toList().asMap().entries;

  List<Widget> divide(Widget t, {bool Function(int)? filterFn}) {
    return isEmpty
        ? []
        : (_enumerate
              .map((e) => [e.value, if (filterFn == null || filterFn(e.key)) t])
              .expand((i) => i)
              .toList()
            ..removeLast());
  }

  List<Widget> around(Widget t) {
    return addToStart(t).addToEnd(t);
  }

  List<Widget> addToStart(Widget t) {
    return _enumerate.map((e) => e.value).toList()..insert(0, t);
  }

  List<Widget> addToEnd(Widget t) {
    return _enumerate.map((e) => e.value).toList()..add(t);
  }
}
