import 'app.dart';

/// An exception thrown when a network operation cannot be completed.
///
/// This may include connection failures, DNS resolution failures, or other
/// transport-level errors.
///
/// Request timeouts are represented separately by `RequestTimeoutException`.
final class NetworkException extends AppException {
  /// Creates a [NetworkException] with an optional message.
  const new([String? message])
    : super(message ?? 'A network error occurred.', code: 'network_exception');
}
