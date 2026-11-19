import 'validator.dart';

/// Provides boolean validation rules for [Validator].
extension BoolRules on Validator<bool> {
  /// Adds a rule that requires the value to be `true`.
  ///
  /// Returns [message] if the value is `false` or `null`.
  ///
  /// Defaults to `'The value must be true.'`.
  Validator<bool> mustBeTrue([String message = 'The value must be true.']) {
    return addRule((v) => (v ?? false) ? null : message);
  }

  /// Adds a rule that requires the value to be `false`.
  ///
  /// Returns [message] if the value is `true` or `null`.
  ///
  /// Defaults to `'The value must be false.'`.
  Validator<bool> mustBeFalse([String message = 'The value must be false.']) {
    return addRule((v) => v == false ? null : message);
  }
}
