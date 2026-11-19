import 'validator.dart';

/// Provides numeric validation rules for [Validator].
extension NumRules on Validator<num> {
  /// Adds a rule that requires a non-negative value.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value cannot be negative.'`.
  Validator<num> nonNegative([
    String message = 'The value cannot be negative.',
  ]) {
    return addRule((v) {
      if (v != null && v < 0) return message;
      return null;
    });
  }

  /// Adds a rule that requires a value strictly greater than [min].
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be greater than $min.'`.
  Validator<num> greaterThan(num min, [String? message]) {
    return addRule((v) {
      if (v != null && v <= min) {
        return message ?? 'The value must be greater than $min.';
      }
      return null;
    });
  }

  /// Adds a rule that requires a value greater than or equal to [min].
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be greater than or equal to $min.'`.
  Validator<num> greaterOrEqual(num min, [String? message]) {
    return addRule((v) {
      if (v != null && v < min) {
        return message ?? 'The value must be greater than or equal to $min.';
      }
      return null;
    });
  }

  /// Adds a rule that requires a value strictly less than [max].
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be less than $max.'`.
  Validator<num> lessThan(num max, [String? message]) {
    return addRule((v) {
      if (v != null && v >= max) {
        return message ?? 'The value must be less than $max.';
      }
      return null;
    });
  }

  /// Adds a rule that requires a value less than or equal to [max].
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be less than or equal to $max.'`.
  Validator<num> lessOrEqual(num max, [String? message]) {
    return addRule((v) {
      if (v != null && v > max) {
        return message ?? 'The value must be less than or equal to $max.';
      }
      return null;
    });
  }

  /// Adds a rule that requires a value between [min] and [max], inclusive.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be between $min and $max.'`.
  Validator<num> between(num min, num max, [String? message]) {
    return addRule((v) {
      if (v != null && (v < min || v > max)) {
        return message ?? 'The value must be between $min and $max.';
      }
      return null;
    });
  }

  /// Adds a rule that limits the decimal places to [decimals].
  ///
  /// Null values and numbers without a decimal point in their string
  /// representation are considered valid.
  /// Counts characters after the decimal point in `toString()`; scientific
  /// notation and floating-point representation are not normalized.
  ///
  /// Defaults to `'The value must have at most $decimals decimal places.'`.
  Validator<num> maxDecimals(int decimals, [String? message]) {
    return addRule((v) {
      if (v == null) return null;

      final text = v.toString();
      if (!text.contains('.')) return null;

      final decimalPart = text.split('.').last;
      if (decimalPart.length > decimals) {
        return message ??
            'The value must have at most $decimals decimal places.';
      }
      return null;
    });
  }

  /// Adds a rule that requires an integer value.
  ///
  /// Null values are considered valid.
  ///
  /// Defaults to `'The value must be an integer.'`.
  Validator<num> integerOnly([
    String message = 'The value must be an integer.',
  ]) {
    return addRule((v) {
      if (v != null && v % 1 != 0) return message;
      return null;
    });
  }
}
