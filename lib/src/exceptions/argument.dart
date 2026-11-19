import 'app.dart';

/// An exception thrown when an argument does not satisfy a required condition.
final class ArgumentException extends AppException {
  /// Creates an [ArgumentException] with the given message.
  const new(super.message) : super(code: 'argument_exception');

  /// Throws an [ArgumentException] if [argument] is null.
  ///
  /// If [message] is provided, it overrides the default message.
  /// Otherwise, [name] is included in the message when non-empty.
  static void throwIfNull(dynamic argument, {String? name, String? message}) {
    if (argument != null) return;

    throw ArgumentException(
      message ??
          (name?.isNotEmpty == true
              ? 'The argument "$name" cannot be null.'
              : 'The argument cannot be null.'),
    );
  }

  /// Throws an [ArgumentException] if [argument] is empty.
  ///
  /// If [message] is provided, it overrides the default message.
  /// Otherwise, [name] is included in the message when non-empty.
  static void throwIfEmpty(String argument, {String? name, String? message}) {
    if (argument.isNotEmpty) return;

    throw ArgumentException(
      message ??
          (name?.isNotEmpty == true
              ? 'The argument "$name" cannot be empty.'
              : 'The argument cannot be empty.'),
    );
  }

  /// Throws an [ArgumentException] if [argument] is false.
  ///
  /// If [message] is provided, it overrides the default message.
  /// Otherwise, [name] is included in the message when non-empty.
  static void throwIfFalse(bool argument, {String? name, String? message}) {
    if (argument) return;

    throw ArgumentException(
      message ??
          (name?.isNotEmpty == true
              ? 'The argument "$name" must be true.'
              : 'The argument must be true.'),
    );
  }
}
