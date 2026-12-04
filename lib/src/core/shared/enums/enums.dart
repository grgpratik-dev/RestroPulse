/// Visual type of a toast. See `showToast`.
enum ToastType { info, success, warning, error }

/// Severity of a log record. See `AppLogger`.
enum LogLevel { debug, info, warning, error }

// global application status
enum AppStatus {
  initializing,
  onboarding,
  unauthenticated,
  checkingRestaurantAccess,
  noRestaurantAccess,
  restaurantAccessPending,
  hasRestaurantAccess,
  restaurantAccessFailure,
}
