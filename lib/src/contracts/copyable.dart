/// Defines a contract for immutable objects that can produce a modified copy
/// of themselves.
///
/// Implementations typically expose a `copyWith` method that preserves the
/// current instance's values while allowing selected properties to be
/// replaced.
abstract interface class Copyable<T extends Object> {
  /// Creates a copy of the current object with the requested modifications.
  T copyWith();
}
