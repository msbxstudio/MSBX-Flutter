import 'app.dart';

/// An exception thrown when an external application, service, or resource
/// cannot be launched.
final class LaunchException extends AppException {
  /// Creates a [LaunchException] with an optional message.
  const new([String? message])
    : super(
        message ?? 'Failed to launch the requested resource.',
        code: 'launch_exception',
      );
}
