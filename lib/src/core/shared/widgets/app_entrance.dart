import 'package:flutter/material.dart';

/// Screen-enter motion (DESIGN.md "Motion"): the child slides up 14 px and
/// fades in over 550 ms, delayed by [order] × 70 ms so sections stagger.
/// Shows the end state immediately when the system's Reduce Motion is on.
class AppEntrance extends StatelessWidget {
  const AppEntrance({required this.child, this.order = 0, super.key});

  final Widget child;

  /// Position in the stagger (0 first).
  final int order;

  static const _duration = Duration(milliseconds: 550);
  static const _step = 70;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final delay = order * _step;
    final total = _duration.inMilliseconds + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      builder: (context, value, child) {
        // Hold at 0 during the delay, then ease over the rest.
        final elapsed = (value * total - delay).clamp(
          0,
          _duration.inMilliseconds,
        );
        final t = Curves.easeOutCubic.transform(
          elapsed / _duration.inMilliseconds,
        );
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 14 * (1 - t)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
