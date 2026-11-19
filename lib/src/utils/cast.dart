/// Casts a dynamic value to the specified type.
///
/// Performs a runtime type cast of [value] to [T]. If the value is not
/// compatible with the requested type, a type error is thrown.
///
/// This helper is useful when extracting strongly typed values from dynamic
/// data, such as route parameters or navigation results.
///
/// Returns [value] cast to type [T].
T cast<T>(dynamic value) {
  return value as T;
}

/// Attempts to cast a dynamic value to the specified type.
///
/// Performs a runtime type check of [value] against [T]. If the value is
/// not compatible with the requested type, null is returned instead
/// of throwing a type error.
///
/// This helper is useful when safely extracting strongly typed values from
/// dynamic data, such as route parameters or navigation results.
///
/// Returns [value] cast to type [T], or null if the cast fails.
T? tryCast<T>(dynamic value) {
  return value is T ? value : null;
}
