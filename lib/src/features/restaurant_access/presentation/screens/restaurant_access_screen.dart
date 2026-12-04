import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_name.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/widgets/access_request_pending_view.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/widgets/restaurant_access_option_card.dart';

class RestaurantAccessScreen extends StatelessWidget {
  const RestaurantAccessScreen({
    this.appStatus = AppStatus.noRestaurantAccess,
    this.failureMessage,
    this.onRetry,
    this.onSignOut,
    super.key,
  });

  final AppStatus appStatus;
  final String? failureMessage;
  final VoidCallback? onRetry;

  /// Lets someone who signed in with the wrong account get back out before
  /// they have a restaurant (Profile, where Log out lives, is not reachable
  /// yet).
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authBackground,
      appBar: AppBar(
        centerTitle: true,
        title: appName(context: context, withIcon: true),
        actions: [
          if (onSignOut != null)
            TextButton(
              key: const ValueKey('restaurant-access-sign-out'),
              onPressed: onSignOut,
              child: const Text('Sign out'),
            ),
        ],
      ),
      body: SafeArea(top: false, child: _buildContent()),
    );
  }

  Widget _buildContent() {
    return switch (appStatus) {
      AppStatus.checkingRestaurantAccess => const Center(
        child: CircularProgressIndicator(),
      ),
      AppStatus.restaurantAccessPending => AccessRequestPendingView(
        onRefresh: onRetry,
      ),
      AppStatus.restaurantAccessFailure => AppStateMessage(
        icon: AppIcons.cloud_off_rounded,
        title: 'Could not check restaurant access',
        message: failureMessage ?? 'Check your connection and try again.',
        iconBackgroundColor: AppColors.warningMuted,
        iconColor: AppColors.warning,
        actions: [
          FilledButton(onPressed: onRetry, child: const Text('Try Again')),
        ],
      ),
      _ => _RestaurantAccessOptions(),
    };
  }
}

class _RestaurantAccessOptions extends StatelessWidget {
  const _RestaurantAccessOptions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.spaceLg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How will you use RestroPulse?',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceXs),
              Text(
                'Create a restaurant to manage it, or join one you have been invited to view.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.neutral700,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceLg),
              RestaurantAccessOptionCard(
                icon: AppIcons.add_business_rounded,
                title: 'Create your restaurant',
                roleLabel: 'Owner access',
                description:
                    'Set up the restaurant and manage sales, expenses, menu items, members, and reports.',
                permissionSummary:
                    'Full access to view and manage restaurant data',
                actionLabel: 'Start restaurant setup',
                onTap: () => context.pushNamed(AppRoute.chooseCountry.name),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              RestaurantAccessOptionCard(
                icon: AppIcons.group_add_outlined,
                title: 'Join a restaurant',
                roleLabel: 'Viewer access',
                description:
                    'Join with an invitation from the owner and stay informed about restaurant performance.',
                permissionSummary:
                    'View only — you cannot add, edit, or delete data',
                actionLabel: 'Enter invitation',
                isViewer: true,
                onTap: () => context.pushNamed(AppRoute.joinRestaurant.name),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              Center(
                child: Text(
                  'An owner can manage member access later.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.neutral600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
