import 'app.dart';

/// An exception thrown when an authentication-related operation fails.
///
/// This may include invalid credentials, expired sessions, or failures
/// communicating with an authentication provider.
final class AuthException extends AppException {
  /// Creates an [AuthException] with an optional message.
  const new([String? message])
    : super(message ?? 'Authentication failed.', code: 'auth_exception');
}
