import 'package:material_ui/material_ui.dart';

/// Provides a mounted check before updating a [State] synchronously.
extension StateExtensions on State<StatefulWidget> {
  /// Runs [fn] through [State.setState] only while this state is mounted.
  ///
  /// Does not invoke [fn] after disposal. The callback must be synchronous,
  /// following the same requirements as [State.setState].
  void safeSetState(VoidCallback fn) {
    if (mounted) {
      // ignore: invalid_use_of_protected_member
      setState(fn);
    }
  }
}
