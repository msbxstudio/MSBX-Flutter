import 'app.dart';

/// Thrown when an operation attempts to create a record that already exists.
///
/// This exception is useful when a uniqueness constraint or equivalent
/// business rule prevents the operation from being completed.
final class DuplicateEntryException extends AppException {
  /// Creates an [DuplicateEntryException] with the given message.
  const new(super.message) : super(code: 'duplicate_entry_exception');
}
