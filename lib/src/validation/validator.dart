/// A validation rule that returns an error message when [value] is invalid.
///
/// Returns `null` when validation succeeds.
typedef ValidationRule<T> = String? Function(T? value);

/// Validates values using an ordered collection of [ValidationRule] functions.
///
/// Rules are evaluated in insertion order. Validation stops at the first
/// non-empty error message, or succeeds if no rule reports an error.
///
/// Adding rules mutates this validator. Reusing it retains previously added
/// rules, and exceptions thrown by a rule propagate to the caller.
/// The implicit unnamed constructor creates an empty validator, which accepts
/// any value, including `null`, until rules are added.
final class Validator<T> {
  final List<ValidationRule<T>> _rules = [];

  /// Adds a validation [rule] and returns this validator for chaining.
  Validator<T> addRule(ValidationRule<T> rule) {
    _rules.add(rule);
    return this;
  }

  /// Validates [value] against the registered rules.
  ///
  /// Returns the first non-empty error message, or `null` if all rules pass.
  /// Whitespace-only messages are ignored, and returned messages are not trimmed.
  String? validate(T? value) {
    for (final rule in _rules) {
      final result = rule(value);
      if (result?.trim().isNotEmpty == true) {
        return result;
      }
    }
    return null;
  }
}
