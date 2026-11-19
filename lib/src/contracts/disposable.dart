import 'dart:async';

/// Defines a component that releases its resources.
abstract interface class Disposable {
  /// Whether the component has been disposed.
  bool get isDisposed;

  /// Releases resources owned by the component.
  FutureOr<void> dispose();
}
