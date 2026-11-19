import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Provides utilities for debugging, logging, and measuring execution time.
///
/// Logging output is restricted to debug mode. Assertion checks follow Dart's
/// assertion behavior, while execution time measurement is available in all
/// build modes.
///
/// All operations are static. The implicit unnamed constructor adds no state
/// or configuration, and construction is not required to use the utilities.
final class Debugger {
  /// Logs [message] with a `[LOG]` prefix in debug mode.
  static void log(String message) {
    if (!kDebugMode) return;

    debugPrint('[LOG] $message');
  }

  /// Logs [message] with a `[WARNING]` prefix in debug mode.
  static void warning(String message) {
    if (!kDebugMode) return;

    debugPrint('[WARNING] $message');
  }

  /// Logs [message] with an `[error]` prefix in debug mode.
  static void error(String message) {
    if (!kDebugMode) return;

    debugPrint('[error] $message');
  }

  /// Logs an [error] and its optional [stackTrace] in debug mode.
  ///
  /// The stack trace is printed separately after the error message.
  static void exception(Object error, [StackTrace? stackTrace]) {
    if (!kDebugMode) return;

    Debugger.error('$error');

    if (stackTrace != null) {
      debugPrint('$stackTrace');
    }
  }

  /// Logs a named [value] in debug mode.
  ///
  /// Formats the output as `name = value`.
  static void value(String name, Object? value) {
    Debugger.log('$name = $value');
  }

  /// Logs [value] as indented JSON under [label] in debug mode.
  ///
  /// Falls back to the string representation of [value] if serialization
  /// fails.
  static void json(String label, Object? value) {
    if (!kDebugMode) return;

    try {
      const encoder = JsonEncoder.withIndent('  ');
      Debugger.log('$label\n${encoder.convert(value)}');
    } catch (_) {
      Debugger.log('$label = $value');
    }
  }

  /// Logs the current stack trace with an optional [message] in debug mode.
  static void trace([String? message]) {
    if (!kDebugMode) return;

    Debugger.log('${message ?? ''}\n${StackTrace.current}');
  }

  /// Asserts that [condition] is true.
  ///
  /// Throws an [AssertionError] with the optional [message] when assertions
  /// are enabled and [condition] is false.
  ///
  /// Defaults to `'Assertion failed'` when [message] is null.
  /// Has no effect when assertions are disabled.
  static void ensure(bool condition, [String? message]) {
    assert(condition, message ?? 'Assertion failed');
  }

  /// Measures the execution time of a synchronous or asynchronous [action].
  ///
  /// Returns the result of [action], preserving its synchronous or
  /// asynchronous completion behavior.
  ///
  /// Logs the elapsed time in milliseconds under [label] in debug mode,
  /// including when the operation fails. Errors propagate to the caller.
  ///
  /// Timing is performed in all build modes, even when logging is disabled.
  static FutureOr<T> time<T>(String label, FutureOr<T> Function() action) {
    final stopwatch = Stopwatch()..start();

    void finish() {
      stopwatch.stop();

      Debugger.log('$label -> ${stopwatch.elapsedMilliseconds} ms');
    }

    try {
      final result = action();

      if (result is Future<T>) {
        return result.whenComplete(finish);
      }

      finish();
      return result;
    } catch (_) {
      finish();
      rethrow;
    }
  }
}
