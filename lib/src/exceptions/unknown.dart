import 'app.dart';

/// An exception thrown when a failure cannot be classified more specifically.
///
/// This exception serves as the final fallback for unexpected errors that
/// reach the application exception boundary.
final class UnknownException extends AppException {
  /// Creates an [UnknownException] with an optional message.
  const new(String? message, {String? code})
    : super(
        message ?? 'An unexpected error occurred.',
        code: code ?? 'unknown_exception',
      );
}
