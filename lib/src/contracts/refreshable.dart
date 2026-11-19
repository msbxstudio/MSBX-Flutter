/// Defines a component whose state can be refreshed asynchronously.
abstract interface class Refreshable {
  /// Refreshes the component's state.
  ///
  /// Completes when the refresh operation finishes.
  Future<void> refresh();
}
