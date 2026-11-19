import 'validator.dart';

/// Provides list validation rules for [Validator].
extension ListRules<T> on Validator<List<T>> {
  /// Adds a rule that requires at least [min] elements.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'At least $min elements are required.'`.
  Validator<List<T>> minLength(int min, [String? message]) {
    return addRule((v) {
      if (v != null && v.length < min) {
        return message ?? 'At least $min elements are required.';
      }
      return null;
    });
  }

  /// Adds a rule that allows at most [max] elements.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'No more than $max elements are allowed.'`.
  Validator<List<T>> maxLength(int max, [String? message]) {
    return addRule((v) {
      if (v != null && v.length > max) {
        return message ?? 'No more than $max elements are allowed.';
      }
      return null;
    });
  }

  /// Adds a rule that requires exactly [length] elements.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'Exactly $length elements are required.'`.
  Validator<List<T>> lengthEquals(int length, [String? message]) {
    return addRule((v) {
      if (v != null && v.length != length) {
        return message ?? 'Exactly $length elements are required.';
      }
      return null;
    });
  }
}
