import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';

/// Asks for one line (or a short note) of text in a bottom sheet. Returns the
/// trimmed text, or null when dismissed.
///
/// The sheet owns its `TextEditingController`. Do not create a controller
/// around `showModalBottomSheet` and dispose it after `await`: the sheet is
/// still animating out then, and Flutter asserts (`_dependents.isEmpty`).
Future<String?> showTextInputSheet(
  BuildContext context, {
  required String title,
  required String buttonLabel,
  String? initialValue,
  String? labelText,
  String? hintText,
  String? prefixText,
  TextInputType? keyboardType,
  List<TextInputFormatter>? inputFormatters,
  TextCapitalization textCapitalization = TextCapitalization.none,
  int minLines = 1,
  int maxLines = 1,
}) => showModalBottomSheet<String>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => _TextInputSheet(
    title: title,
    buttonLabel: buttonLabel,
    initialValue: initialValue,
    labelText: labelText,
    hintText: hintText,
    prefixText: prefixText,
    keyboardType: keyboardType,
    inputFormatters: inputFormatters,
    textCapitalization: textCapitalization,
    minLines: minLines,
    maxLines: maxLines,
  ),
);

class _TextInputSheet extends StatefulWidget {
  const _TextInputSheet({
    required this.title,
    required this.buttonLabel,
    this.initialValue,
    this.labelText,
    this.hintText,
    this.prefixText,
    this.keyboardType,
    this.inputFormatters,
    required this.textCapitalization,
    required this.minLines,
    required this.maxLines,
  });

  final String title;
  final String buttonLabel;
  final String? initialValue;
  final String? labelText;
  final String? hintText;
  final String? prefixText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final int minLines;
  final int maxLines;

  @override
  State<_TextInputSheet> createState() => _TextInputSheetState();
}

class _TextInputSheetState extends State<_TextInputSheet> {
  late final _controller = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(_controller.text.trim());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.spaceMd,
          AppSpacing.spaceXs,
          AppSpacing.spaceMd,
          MediaQuery.viewInsetsOf(context).bottom + AppSpacing.spaceMd,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            TextField(
              controller: _controller,
              autofocus: true,
              keyboardType: widget.keyboardType,
              inputFormatters: widget.inputFormatters,
              textCapitalization: widget.textCapitalization,
              minLines: widget.minLines,
              maxLines: widget.maxLines,
              onSubmitted: widget.maxLines == 1 ? (_) => _submit() : null,
              decoration: InputDecoration(
                labelText: widget.labelText,
                hintText: widget.hintText,
                prefixText: widget.prefixText,
              ),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            FilledButton(onPressed: _submit, child: Text(widget.buttonLabel)),
          ],
        ),
      ),
    );
  }
}
