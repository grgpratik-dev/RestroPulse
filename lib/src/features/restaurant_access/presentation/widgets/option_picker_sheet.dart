import 'package:flutter/material.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// Opens a searchable list of [options] and returns the one tapped, or null.
///
/// Used for the currency and timezone at restaurant setup. The search text is
/// presentation-only, so it lives in the sheet rather than a cubit.
Future<String?> showOptionPickerSheet(
  BuildContext context, {
  required String title,
  required String searchHint,
  required List<String> options,
  String? selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _OptionPickerSheet(
      title: title,
      searchHint: searchHint,
      options: options,
      selected: selected,
    ),
  );
}

class _OptionPickerSheet extends StatefulWidget {
  const _OptionPickerSheet({
    required this.title,
    required this.searchHint,
    required this.options,
    this.selected,
  });

  final String title;
  final String searchHint;
  final List<String> options;
  final String? selected;

  @override
  State<_OptionPickerSheet> createState() => _OptionPickerSheetState();
}

class _OptionPickerSheetState extends State<_OptionPickerSheet> {
  String _query = '';

  List<String> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return widget.options;
    return widget.options
        .where(
          (option) => option.toLowerCase().replaceAll('_', ' ').contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final options = _filtered;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.35,
        maxChildSize: 0.92,
        expand: false,
        builder: (context, scrollController) => CustomScrollView(
          controller: scrollController,
          slivers: [
            PinnedHeaderSliver(
              child: ColoredBox(
                color: colors.surface,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.spaceLg,
                    AppSpacing.spaceXs,
                    AppSpacing.spaceLg,
                    AppSpacing.spaceMd,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        widget.title,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.spaceMd),
                      AppTextFormField(
                        hintText: widget.searchHint,
                        inputType: AppTextFieldInputType.search,
                        textInputAction: TextInputAction.search,
                        autocorrect: false,
                        onChanged: (value) {
                          setState(() => _query = value);
                          if (scrollController.hasClients) {
                            scrollController.jumpTo(0);
                          }
                        },
                        prefixIcon: AppIcon(
                          AppIcons.search_rounded,
                          width: AppSpacing.spaceLg,
                          height: AppSpacing.spaceLg,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (options.isEmpty)
              const SliverToBoxAdapter(
                child: AppStateMessage(
                  icon: AppIcons.search_off_rounded,
                  title: 'Nothing found',
                  message: 'Try a different search.',
                ),
              )
            else
              SliverList.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = option == widget.selected;
                  return ListTile(
                    key: ValueKey('option-$option'),
                    selected: isSelected,
                    selectedColor: colors.primary,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceLg,
                    ),
                    title: Text(option.replaceAll('_', ' ')),
                    trailing: isSelected
                        ? AppIcon(
                            AppIcons.check_rounded,
                            width: 20,
                            height: 20,
                            colorFilter: ColorFilter.mode(
                              colors.primary,
                              BlendMode.srcIn,
                            ),
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(option),
                  );
                },
              ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.spaceLg),
            ),
          ],
        ),
      ),
    );
  }
}
