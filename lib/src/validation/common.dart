import 'validator.dart';

/// Provides common validation rules for all [Validator] types.
extension CommonRules<T> on Validator<T> {
  /// Adds a rule that requires a non-null, non-empty value.
  ///
  /// Strings containing only whitespace and empty collections are invalid.
  /// Other types are invalid only when `null`.
  ///
  /// Defaults to `'This field is required.'`.
  Validator<T> required([String message = 'This field is required.']) {
    return addRule((v) {
      if (v == null) return message;

      if (v is String && v.trim().isEmpty) return message;

      if (v is Iterable && v.isEmpty) return message;

      if (v is Map && v.isEmpty) return message;

      return null;
    });
  }
}
