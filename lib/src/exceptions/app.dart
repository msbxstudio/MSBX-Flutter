import 'dart:core';

/// The base class for application-level exceptions.
///
/// Provides a stable [code] for identifying failures independently of their
/// [message], allowing consistent error handling, logging, and mapping.
///
/// Exception messages are intended for diagnostics. User-facing messages
/// should generally be handled by the presentation layer.
abstract class AppException implements Exception {
  /// A human-readable description of the failure.
  final String message;

  /// A stable machine-readable identifier for the failure.
  final String code;

  /// Creates an [AppException] with the given [message] and [code].
  const new(this.message, {required this.code});

  @override
  String toString() => message;
}
