import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Provides a base interface for accessing application environment variables.
///
/// Retrieves configuration values from Dart environment declarations or
/// a `.env` file, depending on the current platform and build mode.
///
/// On web release builds, values are obtained from Dart environment
/// declarations supplied at compile time. In all other cases, values
/// are read from the environment loaded by [flutter_dotenv].
///
/// Call [ensureInitialized] before accessing values that depend on the
/// `.env` file to ensure that the environment has been loaded.
abstract base class Env {
  /// Whether configuration should be read from Dart environment declarations.
  ///
  /// Returns `true` only when the application is running on the web in
  /// release mode.
  static bool get _useDartDefine => kIsWeb && kReleaseMode;

  /// Retrieves an environment variable by its [key].
  ///
  /// On web release builds, returns the value supplied through Dart
  /// environment declarations. On other platforms and build modes,
  /// retrieves the value from the loaded `.env` file.
  ///
  /// Returns [defaultValue] if the variable is not defined.
  @protected
  String get(String key, {String defaultValue = ''}) {
    if (_useDartDefine) {
      return String.fromEnvironment(key);
    }

    return dotenv.env[key] ?? defaultValue;
  }

  /// Loads environment variables from the specified [fileName].
  ///
  /// This method should be awaited during application initialization before
  /// accessing configuration values on platforms or build modes that use
  /// [dotenv].
  ///
  /// Returns a [Future] that completes when the environment file has been
  /// loaded, or completes with an error if loading fails.
  static Future<void> ensureInitialized({String fileName = '.env'}) async {
    if (_useDartDefine) return;

    return await dotenv.load(fileName: fileName);
  }
}
