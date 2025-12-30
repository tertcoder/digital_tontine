// ═══════════════════════════════════════════════════════════════════════════
// CORE MODULE - Barrel Export
// ═══════════════════════════════════════════════════════════════════════════
//
// This file exports all core functionality for easy importing.
//
// USAGE:
//   import 'package:digital_tontine/core/core.dart';
//
// ARCHITECTURE:
//   Core contains global, reusable, non-feature-specific code:
//   - Configuration & Constants
//   - Error handling (Exceptions & Failures)
//   - Network utilities
//   - Theme & Styling
//   - Reusable widgets
//   - Utility functions
//
// ═══════════════════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────────────────────────
// CONFIGURATION
// ─────────────────────────────────────────────────────────────────────────────
export 'config/api_config.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CONSTANTS
// ─────────────────────────────────────────────────────────────────────────────
export 'constants/app_constants.dart';

// ─────────────────────────────────────────────────────────────────────────────
// DEPENDENCY INJECTION
// ─────────────────────────────────────────────────────────────────────────────
export 'di/injection_container.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ERROR HANDLING
// ─────────────────────────────────────────────────────────────────────────────
export 'errors/failures.dart'; // Domain layer errors (returned via Either)
export 'errors/exceptions.dart'; // Data layer errors (thrown/caught)

// ─────────────────────────────────────────────────────────────────────────────
// NETWORK
// ─────────────────────────────────────────────────────────────────────────────
export 'network/http_client.dart';

// ─────────────────────────────────────────────────────────────────────────────
// NAVIGATION
// ─────────────────────────────────────────────────────────────────────────────
export 'router/app_router.dart';

// ─────────────────────────────────────────────────────────────────────────────
// THEME
// ─────────────────────────────────────────────────────────────────────────────
export 'theme/app_colors.dart';
export 'theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────────────────────
// USE CASES (Base Interface)
// ─────────────────────────────────────────────────────────────────────────────
export 'usecases/usecase.dart';

// ─────────────────────────────────────────────────────────────────────────────
// UTILITIES
// ─────────────────────────────────────────────────────────────────────────────
export 'utils/currency_formatter.dart';
export 'utils/date_formatter.dart';
export 'utils/extensions.dart';
export 'utils/formatters.dart';
export 'utils/validators.dart';

// ─────────────────────────────────────────────────────────────────────────────
// REUSABLE WIDGETS
// ─────────────────────────────────────────────────────────────────────────────
export 'widgets/confirm_dialog.dart';
export 'widgets/currency_display.dart';
export 'widgets/custom_button.dart';
export 'widgets/custom_text_field.dart';
export 'widgets/empty_state.dart';
export 'widgets/error_widget.dart';
export 'widgets/loading_indicator.dart';
export 'widgets/member_avatar.dart';
export 'widgets/stat_card.dart';
export 'widgets/status_badge.dart';
export 'widgets/transaction_tile.dart';
