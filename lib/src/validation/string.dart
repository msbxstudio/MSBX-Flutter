import 'validator.dart';

/// Provides string validation rules for [Validator].
extension StringRules on Validator<String> {
  /// Adds a rule that requires at least [min] characters.
  ///
  /// Length is measured in UTF-16 code units using [String.length], rather than
  /// user-perceived characters. The input is not trimmed.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'At least $min characters are required.'`.
  Validator<String> minLength(int min, [String? message]) {
    return addRule(
      (v) => (v != null && v.length < min)
          ? (message ?? 'At least $min characters are required.')
          : null,
    );
  }

  /// Adds a rule that allows at most [max] characters.
  ///
  /// Length is measured in UTF-16 code units using [String.length].
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'No more than $max characters are allowed.'`.
  Validator<String> maxLength(int max, [String? message]) {
    return addRule(
      (v) => (v != null && v.length > max)
          ? (message ?? 'No more than $max characters are allowed.')
          : null,
    );
  }

  /// Adds a rule that requires a valid email address format.
  ///
  /// Null and empty values are considered invalid.
  /// Uses a simple regular expression with a two-to-four-character final domain
  /// segment. This is a format check, not a complete email-address validator.
  /// Non-empty input is matched without trimming.
  ///
  /// Defaults to `'Please enter a valid email address.'`.
  Validator<String> email([
    String message = 'Please enter a valid email address.',
  ]) {
    return addRule((v) {
      if (v == null || v.trim().isEmpty) return message;

      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      return emailRegex.hasMatch(v) ? null : message;
    });
  }

  /// Adds a rule that requires the value to match [otherValueGetter].
  ///
  /// The comparison value is retrieved each time validation runs.
  ///
  /// Defaults to `'The values do not match.'`.
  Validator<String> matches(
    String Function() otherValueGetter, [
    String message = 'The values do not match.',
  ]) {
    return addRule((v) => v != otherValueGetter() ? message : null);
  }

  /// Adds a rule that requires the value to contain [pattern].
  ///
  /// The comparison is case-sensitive. Null values are considered valid.
  ///
  /// Defaults to `'The value must contain "$pattern".'`.
  Validator<String> shouldContain(Pattern pattern, [String? message]) {
    return addRule(
      (v) => (v != null && !v.contains(pattern))
          ? (message ?? 'The value must contain "$pattern".')
          : null,
    );
  }

  /// Adds a rule that requires the value not to contain [pattern].
  ///
  /// The comparison is case-sensitive. Null values are considered valid.
  ///
  /// Defaults to `'The value must not contain "$pattern".'`.
  Validator<String> shouldNotContain(Pattern pattern, [String? message]) {
    return addRule(
      (v) => (v != null && v.contains(pattern))
          ? (message ?? 'The value must not contain "$pattern".')
          : null,
    );
  }
}
