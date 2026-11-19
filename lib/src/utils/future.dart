import 'dart:async';
import 'dart:core';

/// Executes a [Future] with a maximum allowed execution time.
///
/// If the operation does not complete within [timeout], the returned
/// future completes with a [TimeoutException].
/// The original operation is not cancelled and may still finish later.
/// Does not convert the timeout into an application-level exception.
///
/// This helper centralizes timeout configuration for asynchronous operations
/// such as HTTP requests, database queries, and remote service calls.
///
/// [future] The asynchronous operation to execute.
/// [timeout] Maximum duration allowed for the operation.
///
/// Returns the result produced by [future].
Future<T> withTimeout<T>(
  Future<T> future, {
  Duration timeout = const Duration(seconds: 10),
}) {
  return future.timeout(timeout);
}
