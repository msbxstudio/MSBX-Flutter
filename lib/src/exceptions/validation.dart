import 'app.dart';

/// An exception thrown when input fails application or domain validation.
final class ValidationException extends AppException {
  /// Creates a [ValidationException] with the given message.
  const new(super.message) : super(code: 'validation_exception');
}
