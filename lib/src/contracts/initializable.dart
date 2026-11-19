import 'dart:async';

/// Defines an asynchronously initializable component.
abstract interface class Initializable {
  /// Whether initialization has completed successfully.
  bool get isInitialized;

  /// Initializes the component.
  FutureOr<void> initialize();
}
