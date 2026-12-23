import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../navigation/sd_header_bar/sd_header_bar.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../sd_empty_state/sd_empty_state.dart';

/// Shows [SDErrorView] in place of [child] when a widget under it throws while building; the rest of the app goes on.
/// Needs [install] once at startup. It does not report: `FlutterError.onError` already has the error.
class SDErrorBoundary extends StatefulWidget {
  const SDErrorBoundary({super.key, required this.title, this.body, required this.retryLabel, this.leaveLabel, this.onLeave, required this.child});

  final String title;
  final String? body;
  final String retryLabel;

  /// Read out for the back button, shown when [onLeave] is set.
  final String? leaveLabel;
  final VoidCallback? onLeave;
  final Widget child;

  /// Hands every failed build to the nearest boundary; with none above it, Flutter's own error widget shows.
  static void install() {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      return _FailedBuild(details);
    };
  }

  @override
  State<SDErrorBoundary> createState() => _SDErrorBoundaryState();
}

class _SDErrorBoundaryState extends State<SDErrorBoundary> {
  bool _failed = false;

  /// A new key builds the child from nothing, so a retry never meets half-built state.
  int _attempt = 0;

  void _fail() {
    if (mounted && !_failed) setState(() => _failed = true);
  }

  void _retry() {
    setState(() {
      _failed = false;
      _attempt++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_failed) return KeyedSubtree(key: ValueKey<int>(_attempt), child: widget.child);

    return SDErrorView(
      title: widget.title,
      body: widget.body,
      retryLabel: widget.retryLabel,
      onRetry: _retry,
      leaveLabel: widget.leaveLabel,
      onLeave: widget.onLeave,
    );
  }
}

/// A screen that could not be shown: what happened, a way to try again and, with [onLeave], a way back.
class SDErrorView extends StatelessWidget {
  const SDErrorView({super.key, required this.title, this.body, required this.retryLabel, required this.onRetry, this.leaveLabel, this.onLeave});

  final String title;
  final String? body;
  final String retryLabel;
  final VoidCallback onRetry;
  final String? leaveLabel;
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.sdTheme.background,
      child: Column(
        children: <Widget>[
          if (onLeave != null) SDHeaderBar(title: '', leadingLabel: leaveLabel, onLeading: onLeave),
          Expanded(
            child: SafeArea(
              top: onLeave == null,
              child: SDEmptyState(kind: SDEmptyKind.page, icon: SDGlyph.warning, title: title, body: body, actionLabel: retryLabel, onAction: onRetry),
            ),
          ),
        ],
      ),
    );
  }
}

/// Stands where the build failed for one frame, until the boundary above takes over.
class _FailedBuild extends StatefulWidget {
  _FailedBuild(this.details) : super(key: UniqueKey());

  final FlutterErrorDetails details;

  @override
  State<_FailedBuild> createState() => _FailedBuildState();
}

class _FailedBuildState extends State<_FailedBuild> {
  _SDErrorBoundaryState? _boundary;

  @override
  void initState() {
    super.initState();
    _boundary = _nearestWorking();
    // A state cannot change while the tree is being built.
    SchedulerBinding.instance.addPostFrameCallback((Duration _) => _boundary?._fail());
  }

  /// Skips a boundary already showing its error view: when that view throws too, the next one up takes it.
  _SDErrorBoundaryState? _nearestWorking() {
    _SDErrorBoundaryState? found;

    context.visitAncestorElements((Element element) {
      if (element is StatefulElement) {
        if (element.state case final _SDErrorBoundaryState state when !state._failed) found = state;
      }

      return found == null;
    });

    return found;
  }

  @override
  Widget build(BuildContext context) {
    return _boundary == null ? ErrorWidget.withDetails(message: widget.details.exceptionAsString()) : const SizedBox.shrink();
  }
}
