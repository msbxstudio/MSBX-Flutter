<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->

TODO: Put a short description of the package here that helps potential users
know whether this package might be useful for them.

## Features

TODO: List what your package can do. Maybe include images, gifs, or videos.

## Getting started

TODO: List prerequisites and provide or point to information on how to
start using the package.

## Usage

TODO: Include short and useful examples for package users. Add longer examples
to `/example` folder.

```dart
const like = 'sample';
```

## Additional information

TODO: Tell users more about the package: where to find more information, how to
contribute to the package, how to file issues, what response they can expect
from the package authors, and more.

## Source organization

Import the public API through `package:msbx/msbx.dart`.

Source files use descriptive `snake_case` names without category suffixes:
the directory identifies the role, and the filename identifies the content.
Public class, extension, and function names retain their existing names.

| Directory | Responsibility | Example files |
| --- | --- | --- |
| `lib/src/config` | Environment configuration and layout thresholds | `env.dart`, `breakpoints.dart` |
| `lib/src/contracts` | Reusable interface contracts | `copyable.dart` |
| `lib/src/exceptions` | Application exception types | `auth.dart`, `request_timeout.dart` |
| `lib/src/extensions` | General extensions on existing types | `build_context.dart`, `date_time.dart` |
| `lib/src/helpers` | Flutter presentation, layout, and navigation helpers | `layout.dart`, `navigation.dart` |
| `lib/src/services` | Application service lifecycle | `app.dart` |
| `lib/src/utils` | General casting, debugging, and asynchronous utilities | `cast.dart`, `debugger.dart`, `future.dart` |
| `lib/src/validation` | Validator and domain-specific validation rules | `validator.dart`, `string.dart`, `common.dart` |

Validation extensions stay with their validator because they belong to that
domain. Screen sizing and responsive selection share `layout.dart`;
theme selection lives in `theme.dart`. Responsive helpers use the
thresholds defined by `Breakpoints` in `config/breakpoints.dart`.

Keep meaningful compound names such as `request_timeout.dart` and
`duplicate_entry.dart`. Test files retain the `_test.dart` suffix required by
the test runner.

Imports through `package:msbx/msbx.dart` retain the existing symbol names.
Direct imports from `lib/src` must use the reorganized file paths.
