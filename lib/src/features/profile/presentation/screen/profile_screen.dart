import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_cubit.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_state.dart';

import 'package:restropulse/src/features/profile/presentation/widgets/logout_confirmation_dialog.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/logout_tile.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/settings_section.dart';
import 'package:restropulse/src/app/cubits/members_access/members_access_cubit.dart';

part '../widgets/settings_tile.dart';
part '../widgets/members_access_settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.onLogout});

  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceMd,
            AppSpacing.spaceSm,
            AppSpacing.spaceMd,
            AppSpacing.space2xl,
          ),
          children: [
            ProfileHeaderCard(
              onEdit: () => context.pushNamed(AppRoute.editRestaurant.name),
            ),
            const SizedBox(height: AppSpacing.spaceXl),
            BlocProvider(
              create: (_) => sl<MembersAccessCubit>()..load(),
              child: SettingsSection(
                title: 'Restaurant',
                children: [
                  const _MembersAccessSettingsTile(),
                  BlocBuilder<MembersAccessCubit, MembersAccessState>(
                    builder: (context, state) => SettingsTile(
                      icon: AppIcons.currency,
                      title: 'Currency',
                      subtitle: state.loading
                          ? 'Loading currency…'
                          : state.data?.currencyCode ??
                                'Currency unavailable · Tap to retry',
                      onTap: () {
                        final currency = state.data?.currencyCode;
                        if (currency != null) {
                          _showCurrencySheet(context, currency);
                        } else {
                          context.read<MembersAccessCubit>().load();
                        }
                      },
                    ),
                  ),
                  SettingsTile(
                    icon: AppIcons.restaurant_menu_rounded,
                    title: 'Menu Categories',
                    subtitle: 'Manage food and drink categories',
                    onTap: () =>
                        context.pushNamed(AppRoute.menuCategories.name),
                  ),
                  SettingsTile(
                    icon: AppIcons.expenseCategories,
                    title: 'Expense Categories',
                    subtitle: 'Manage expense classifications',
                    onTap: () =>
                        context.pushNamed(AppRoute.expenseCategories.name),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.spaceXl),
            SettingsSection(
              title: 'Account',
              children: [
                SettingsTile(
                  icon: AppIcons.person_outline_rounded,
                  title: 'Personal Information',
                  subtitle: 'Name and account details',
                  onTap: () =>
                      context.pushNamed(AppRoute.personalInformation.name),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.spaceXl),
            SettingsSection(
              title: 'Support',
              children: [
                SettingsTile(
                  icon: AppIcons.help_outline_rounded,
                  title: 'Help & Support',
                  onTap: () => context.pushNamed(AppRoute.helpSupport.name),
                ),
                SettingsTile(
                  icon: AppIcons.description_outlined,
                  title: 'Terms of Service',
                  onTap: () => _showPlaceholder(context, 'Terms of service'),
                ),
                SettingsTile(
                  icon: AppIcons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () => _showPlaceholder(context, 'Privacy policy'),
                ),
                SettingsTile(
                  icon: AppIcons.info_outline_rounded,
                  title: 'About RestroPulse',
                  subtitle: 'Version 1.0.0',
                  onTap: () => _showAboutDialog(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.spaceXl),
            LogoutTile(onTap: () => _confirmLogout(context)),
          ],
        ),
      ),
    );

    if (onLogout != null) return scaffold;

    return BlocListener<SignOutCubit, SignOutState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status != SignOutStatus.failure) return;

        showToast(
          context,
          message: state.message ?? 'Could not log out.',
          type: ToastType.error,
        );
      },
      child: scaffold,
    );
  }

  void _showPlaceholder(BuildContext context, String feature) {
    showToast(
      context,
      message: '$feature settings are coming soon.',
      type: ToastType.info,
    );
  }

  Future<void> _showCurrencySheet(BuildContext context, String currencyCode) {
    final theme = Theme.of(context);

    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: theme.colorScheme.surface,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spaceLg,
              AppSpacing.spaceXs,
              AppSpacing.spaceLg,
              AppSpacing.spaceLg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Restaurant currency',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceMd),
                Material(
                  color: AppColors.splashAccent.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: ListTile(
                    onTap: () => Navigator.of(sheetContext).pop(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spaceMd,
                      vertical: AppSpacing.space2xs,
                    ),
                    leading: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        currencyCode,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    title: Text(currencyCode),
                    subtitle: const Text(
                      'Set when your restaurant was created',
                    ),
                    trailing: AppIcon(
                      AppIcons.check_circle_rounded,
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showAboutDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => const AppConfirmationDialog(
        title: 'RestroPulse',
        message:
            'A simple restaurant performance and analytics companion.\n\nVersion 1.0.0',
        confirmLabel: 'Close',
        icon: AppIcons.storefront_rounded,
        showCancelButton: false,
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return LogoutConfirmationDialog(
          onCancel: () => Navigator.of(dialogContext).pop(false),
          onConfirm: () => context.read<SignOutCubit>().signOut(),
        );
      },
    );

    if (confirmed != true || !context.mounted) return;
    if (onLogout != null) {
      onLogout!();
    } else {
      await context.read<SignOutCubit>().signOut();
    }
  }
}
