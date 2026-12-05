import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';

/// "By continuing, you consent to our Terms of Service and Privacy Policy."
/// under sign-in. The two names open the documents; core cannot know the
/// routes, so the screen passes what each tap does.
class AppFooter extends StatefulWidget {
  const AppFooter({this.onTerms, this.onPrivacy, super.key});

  final VoidCallback? onTerms;
  final VoidCallback? onPrivacy;

  @override
  State<AppFooter> createState() => _AppFooterState();
}

class _AppFooterState extends State<AppFooter> {
  late final _terms = TapGestureRecognizer()
    ..onTap = () => widget.onTerms?.call();
  late final _privacy = TapGestureRecognizer()
    ..onTap = () => widget.onPrivacy?.call();

  @override
  void dispose() {
    _terms.dispose();
    _privacy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const link = TextStyle(color: AppColors.brand, fontWeight: FontWeight.w600);
    return Text.rich(
      TextSpan(
        text: 'By continuing, you consent to our ',
        children: [
          TextSpan(text: 'Terms of Service', style: link, recognizer: _terms),
          const TextSpan(text: ' and '),
          TextSpan(text: 'Privacy Policy', style: link, recognizer: _privacy),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontSize: 12,
        height: 1.5,
      ),
    );
  }
}
