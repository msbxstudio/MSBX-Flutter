import 'dart:async';

import 'package:flutter/foundation.dart';

/// Defines the asynchronous lifecycle of an application service.
///
/// Supports existing instances and lazy creation, concurrent initialization,
/// and idempotent disposal.
///
/// Once disposed, a service cannot be initialized again.
abstract class AppService<T extends Object> {
  /// Creates a service using an existing [instance].
  ///
  /// [initialize] must still complete before [service] can be accessed.
  AppService.eager(T instance) : _instance = instance, _factory = null;

  /// Creates a service using a deferred [factory].
  ///
  /// The factory is invoked during [initialize].
  AppService.lazy(FutureOr<T> Function() factory) : _factory = factory;

  final FutureOr<T> Function()? _factory;

  T? _instance;

  Future<void>? _initialization;
  Future<void>? _disposal;

  bool _initialized = false;
  bool _disposed = false;

  /// Whether initialization has completed successfully.
  bool get isInitialized => _initialized && !_disposed;

  /// Whether the service has been permanently disposed.
  bool get isDisposed => _disposed;

  /// Returns the initialized service instance.
  ///
  /// Throws a [StateError] if the service is not initialized or is disposed.
  @protected
  T get service {
    if (_disposed) {
      throw StateError('Service has been disposed.');
    }

    if (!_initialized) {
      throw StateError('Service has not been initialized.');
    }

    return _instance!;
  }

  /// Initializes the service and its resources.
  ///
  /// Concurrent calls share the same initialization operation.
  ///
  /// Initialization failures trigger cleanup and permanently
  /// dispose the service.
  @nonVirtual
  Future<void> initialize() {
    if (_disposed) {
      return Future.error(StateError('Cannot initialize a disposed service.'));
    }

    if (_initialized) return Future.value();

    return _initialization ??= _initialize();
  }

  Future<void> _initialize() async {
    try {
      final instance = _instance ?? await _factory!();

      _instance = instance;

      await onInitialize(instance);

      _initialized = !_disposed;
    } catch (_) {
      _disposed = true;

      try {
        await _release();
      } catch (_) {
        // Preserve the original initialization error.
      }

      rethrow;
    }
  }

  /// Configures the underlying [instance] during initialization.
  @protected
  FutureOr<void> onInitialize(T instance) {}

  /// Permanently disposes the service and releases its resources.
  ///
  /// Waits for any pending initialization before cleanup.
  /// Concurrent calls share the same disposal operation.
  /// Errors from [onDispose] propagate to the caller. The instance is cleared
  /// before the hook runs, and subsequent disposal calls do not retry cleanup.
  @nonVirtual
  Future<void> dispose() {
    return _disposal ??= _dispose();
  }

  Future<void> _dispose() async {
    _disposed = true;

    try {
      await _initialization;
    } catch (_) {
      // Initialization failures already trigger cleanup.
    }

    await _release();
  }

  /// Releases resources owned by the underlying [instance].
  @protected
  FutureOr<void> onDispose(T instance) {}

  Future<void> _release() async {
    final instance = _instance;

    _instance = null;
    _initialized = false;

    if (instance != null) {
      await onDispose(instance);
    }
  }
}
