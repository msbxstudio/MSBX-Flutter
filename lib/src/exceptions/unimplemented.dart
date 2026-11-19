import 'app.dart';

/// An exception thrown when a requested operation has not been implemented.
///
/// This exception is intended for functionality that is not yet implemented
/// or is intentionally unsupported, rather than recoverable runtime failures.
final class UnimplementException extends AppException {
  /// Creates an [UnimplementException] with an optional message.
  const new([String? message])
    : super(
        message ?? 'This operation is not implemented.',
        code: 'unimplemented_exception',
      );
}
