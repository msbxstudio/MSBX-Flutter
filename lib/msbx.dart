// ignore_for_file: unnecessary_library_name

/// Shared configuration, contracts, exceptions, extensions, UI helpers,
/// service lifecycles, utilities, and validation rules for Flutter applications.
///
/// Import this library to access the public MSBX API. Implementation files under
/// `src/` are not supported import paths for consumers.
library msbx;

// ---------------------------------------------------------------------------
// Config
// ---------------------------------------------------------------------------
export 'src/config/breakpoints.dart';
export 'src/config/env.dart';

// ---------------------------------------------------------------------------
// Contracts
// ---------------------------------------------------------------------------
export 'src/contracts/copyable.dart';
export 'src/contracts/disposable.dart';
export 'src/contracts/initializable.dart';
export 'src/contracts/refreshable.dart';

// ---------------------------------------------------------------------------
// Exceptions
// ---------------------------------------------------------------------------
export 'src/exceptions/app.dart';
export 'src/exceptions/argument.dart';
export 'src/exceptions/auth.dart';
export 'src/exceptions/duplicate_entry.dart';
export 'src/exceptions/launch.dart';
export 'src/exceptions/network.dart';
export 'src/exceptions/not_found.dart';
export 'src/exceptions/request_timeout.dart';
export 'src/exceptions/server.dart';
export 'src/exceptions/unimplemented.dart';
export 'src/exceptions/unknown.dart';
export 'src/exceptions/validation.dart';

// ---------------------------------------------------------------------------
// Extensions
// ---------------------------------------------------------------------------
export 'src/extensions/build_context.dart';
export 'src/extensions/date_time.dart';
export 'src/extensions/iterable.dart';
export 'src/extensions/state.dart';
export 'src/extensions/widget.dart';

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------
export 'src/helpers/layout.dart';
export 'src/helpers/modal.dart';
export 'src/helpers/navigation.dart';
export 'src/helpers/snackbar.dart';
export 'src/helpers/theme.dart';

// ---------------------------------------------------------------------------
// Services
// ---------------------------------------------------------------------------
export 'src/services/app.dart';

// ---------------------------------------------------------------------------
// Utils
// ---------------------------------------------------------------------------
export 'src/utils/cast.dart';
export 'src/utils/debugger.dart';
export 'src/utils/future.dart';

// ---------------------------------------------------------------------------
// Validation
// ---------------------------------------------------------------------------
export 'src/validation/bool.dart';
export 'src/validation/common.dart';
export 'src/validation/list.dart';
export 'src/validation/num.dart';
export 'src/validation/string.dart';
export 'src/validation/validator.dart';
