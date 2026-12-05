import 'package:flutter/material.dart';

/// Grows a number from 0 to [value] on first build ("numbers count up").
/// [format] turns the current value into text.
class AppCountUp extends StatelessWidget {
  const AppCountUp({
    required this.value,
    required this.format,
    this.style,
    super.key,
  });

  final double value;
  final String Function(double value) format;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Text(format(value), style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, current, _) =>
          Text(format(current), style: style, semanticsLabel: format(value)),
    );
  }
}
