import 'app.dart';

/// An exception thrown when a server cannot successfully process a request.
///
/// This may include internal server errors, unavailable services, or other
/// failures returned by the remote server.
final class ServerException extends AppException {
  /// Creates a [ServerException] with an optional message.
  const new([String? message])
    : super(message ?? 'A server error occurred.', code: 'server_exception');
}
