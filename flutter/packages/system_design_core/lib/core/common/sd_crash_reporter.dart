/// The crash-reporting sink behind [SDLogger.error].
///
/// **This package holds the contract, never a vendor.** The interface and the
/// no-op live here so any app can log without deciding what reports; the
/// implementation that talks to Crashlytics, Sentry or anything else lives in
/// the host app and is handed over with [attach]. That is what keeps this
/// package free of `firebase_crashlytics` — an app that reports nothing pays
/// nothing, and an app that swaps vendors changes one file.
///
/// **It is a no-op until [attach] is called**, which an app's bootstrap does
/// after its reporter exists. That is what lets [SDLogger] be called from a
/// pure-Dart unit test, a `domain/` service, or any code path that runs before
/// the vendor SDK is initialized, without either crashing or silently
/// starting it.
abstract class SDCrashReporter {
  /// The live reporter. Starts as a no-op; the app's bootstrap swaps in a
  /// real one.
  static SDCrashReporter instance = const _NoopSDCrashReporter();

  /// Point [instance] at a real reporter. Called once, from the app's
  /// bootstrap.
  static void attach(SDCrashReporter reporter) {
    instance = reporter;
  }

  /// Reset to the no-op reporter. For tests, and for a build that has opted
  /// out of reporting.
  static void detach() {
    instance = const _NoopSDCrashReporter();
  }

  /// Record a non-fatal failure.
  void recordError(String reason, {Object? error, StackTrace? stackTrace});

  /// Record a failure nothing caught — it counts against the crash-free rate.
  ///
  /// Only `SDBootstrap`'s three error hooks call this, through
  /// `SDLogger.fatal`. A reporter with no fatal kind of its own falls back
  /// to [recordError], so the failure is still seen.
  void recordFatal(String reason, {Object? error, StackTrace? stackTrace}) =>
      recordError(reason, error: error, stackTrace: stackTrace);

  /// Leave a breadcrumb: a line attached to whatever report comes next.
  ///
  /// `SDLogger` passes the flow tag and the message only, **never the data**,
  /// so what a release build sends here is what a developer wrote, not what
  /// a user typed.
  void log(String message) {}

  /// Tag every subsequent report with the signed-in user, so an issue can be
  /// traced to the account that hit it.
  ///
  /// Pass an opaque account id and nothing else — never an email, a display
  /// name or a workspace name. Those are personal data that would then live
  /// in a third-party dashboard.
  void setUserId(String? uid);
}

class _NoopSDCrashReporter implements SDCrashReporter {
  const _NoopSDCrashReporter();

  @override
  void recordError(String reason, {Object? error, StackTrace? stackTrace}) {}

  @override
  void recordFatal(String reason, {Object? error, StackTrace? stackTrace}) {}

  @override
  void log(String message) {}

  @override
  void setUserId(String? uid) {}
}

// The name before the kit had one version, for `flutter/legacy/`: deleted with that folder.
typedef SdCrashReporter = SDCrashReporter;
