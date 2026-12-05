import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_choice_pill.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// A horizontally scrolling row of [AppChoicePill]s, inset like cards.
class AppChoicePillRow<T> extends StatelessWidget {
  const AppChoicePillRow({
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
    this.keyPrefix,
    super.key,
  });

  final List<T> options;
  final T selected;
  final String Function(T option) labelOf;
  final ValueChanged<T> onSelected;

  /// Each pill gets `ValueKey('$keyPrefix-${labelOf(option)}')` for tests.
  final String? keyPrefix;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.space2xs + 2),
            AppChoicePill(
              key: keyPrefix == null
                  ? null
                  : ValueKey('$keyPrefix-${labelOf(options[i])}'),
              label: labelOf(options[i]),
              selected: options[i] == selected,
              onTap: () => onSelected(options[i]),
            ),
          ],
        ],
      ),
    );
  }
}
