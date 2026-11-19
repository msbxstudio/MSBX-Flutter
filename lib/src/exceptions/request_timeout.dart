import 'app.dart';

/// An exception thrown when a network request exceeds its configured time limit.
///
/// A timeout does not necessarily indicate a loss of network connectivity.
/// It may result from network congestion, an unavailable server, or a
/// long-running operation.
final class RequestTimeoutException extends AppException {
  /// Creates a [RequestTimeoutException] with an optional message.
  const new([String? message])
    : super(
        message ?? 'The request timed out.',
        code: 'request_timeout_exception',
      );
}
