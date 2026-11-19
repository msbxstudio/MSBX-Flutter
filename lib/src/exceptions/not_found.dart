import 'app.dart';

/// An exception thrown when a requested entity or resource cannot be found.
final class NotFoundException extends AppException {
  /// Creates a [NotFoundException] with the given message.
  const new(super.message) : super(code: 'not_found_exception');
}
