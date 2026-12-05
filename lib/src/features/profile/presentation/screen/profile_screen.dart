import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/cubits/members_access/members_access_cubit.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_cubit.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_state.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_confirmation_dialog.dart';
import 'package:restropulse/src/core/shared/widgets/app_icon.dart';
import 'package:restropulse/src/core/shared/widgets/app_bottom_nav_bar.dart';
import 'package:restropulse/src/core/shared/widgets/app_screen_header.dart';
import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_radius.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/core/theme/app_typography.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/logout_confirmation_dialog.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/logout_tile.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/members_access_settings_tile.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_header.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/settings_section.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/settings_tile.dart';

/// The Profile tab: the restaurant and the signed-in person, settings, and
/// log out. Expects a [ProfileCubit] above it.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({this.canManage = true, this.onLogout, super.key});

  /// Owners edit the restaurant; Viewers only read.
  final bool canManage;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final restaurant = context.watch<RestaurantContextCubit>().state.context;
    final profile = context.watch<ProfileCubit>().state;
    final account = profile.account;
    final role = canManage ? 'Owner' : 'Viewer';
    final currency = restaurant?.currencyCode;
    final fullName = account?.fullName?.trim() ?? '';
    // Until the account has loaded, show the plain row, not the reminder.
    final hasName = account == null || fullName.isNotEmpty;

    final scaffold = Scaffold(
      backgroundColor: AppColors.page,
      body: Column(
        children: [
          const AppScreenHeader(title: 'Profile'),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.spaceMd,
                AppSpacing.spaceXs,
                AppSpacing.spaceMd,
                AppBottomNavBar.totalHeight + AppSpacing.spaceMd,
              ),
              children: [
                const SizedBox(height: AppSpacing.spaceXs),
                ProfileHeader(
                  restaurantName:
                      profile.restaurant?.name ??
                      restaurant?.restaurantName ??
                      '',
                  initials: restaurant?.initials ?? '',
                  // The header shows the logo large, so it loads the full
                  // size, not the thumbnail.
                  logoUrl: profile.restaurant?.logoUrl,
                  address: profile.restaurant?.address,
                  role: role,
                  currency: currency,
                  onEdit: canManage ? () => _editRestaurant(context) : null,
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                BlocProvider(
                  create: (_) => sl<MembersAccessCubit>()..load(),
                  child: SettingsSection(
                    title: 'Restaurant',
                    children: [
                      const MembersAccessSettingsTile(),
                      SettingsTile(
                        icon: AppIcons.currency,
                        title: 'Currency',
                        subtitle: currency ?? 'Loading…',
                        onTap: () {
                          if (currency != null) {
                            _showCurrencySheet(context, currency);
                          }
                        },
                      ),
                      SettingsTile(
                        icon: AppIcons.restaurant_menu_rounded,
                        title: 'Menu categories',
                        subtitle: 'Group dishes on the Menu tab',
                        onTap: () =>
                            context.pushNamed(AppRoute.menuCategories.name),
                      ),
                      SettingsTile(
                        icon: AppIcons.expenseCategories,
                        title: 'Expense categories',
                        subtitle: 'How costs are filed',
                        onTap: () =>
                            context.pushNamed(AppRoute.expenseCategories.name),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                SettingsSection(
                  title: 'Account',
                  children: [
                    // Same row as every other setting; asks for a name when there
                    // is none.
                    SettingsTile(
                      key: ValueKey(
                        hasName
                            ? 'profile-personal-information'
                            : 'profile-add-name-banner',
                      ),
                      icon: AppIcons.person_outline_rounded,
                      title: 'Personal information',
                      subtitle: hasName
                          ? 'Your name, phone and photo'
                          : 'Add your name so your team knows you',
                      onTap: () => _openPersonalInformation(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                SettingsSection(
                  title: 'Support',
                  children: [
                    SettingsTile(
                      icon: AppIcons.help_outline_rounded,
                      title: 'Help & support',
                      onTap: () => context.pushNamed(AppRoute.helpSupport.name),
                    ),
                    SettingsTile(
                      icon: AppIcons.description_outlined,
                      title: 'Terms of service',
                      onTap: () => context.pushNamed(AppRoute.terms.name),
                    ),
                    SettingsTile(
                      icon: AppIcons.privacy_tip_outlined,
                      title: 'Privacy policy',
                      onTap: () => context.pushNamed(AppRoute.privacy.name),
                    ),
                    SettingsTile(
                      icon: AppIcons.info_outline_rounded,
                      title: 'About RestroPulse',
                      subtitle: 'Version 1.0.0',
                      onTap: () => _showAbout(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.spaceLg),
                LogoutTile(onTap: () => _confirmLogout(context)),
              ],
            ),
          ),
        ],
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

  Future<void> _openPersonalInformation(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    await context.pushNamed(AppRoute.personalInformation.name);
    await cubit.load();
  }

  Future<void> _editRestaurant(BuildContext context) async {
    final profile = context.read<ProfileCubit>();
    final restaurant = context.read<RestaurantContextCubit>();
    final saved = await context.pushNamed<bool>(AppRoute.editRestaurant.name);
    // The logo saves as soon as it is picked, so reload even without
    // "Save changes"; the restaurant name only changes on save.
    await Future.wait([profile.load(), if (saved == true) restaurant.load()]);
  }

  Future<void> _showCurrencySheet(BuildContext context, String currency) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) => SafeArea(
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
                style: AppTypography.titleLarge.copyWith(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.space2xs),
              Text(
                'Set when the restaurant was created. Every amount in '
                'RestroPulse uses it.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceMd),
              Container(
                padding: const EdgeInsets.all(AppSpacing.spaceSm),
                decoration: BoxDecoration(
                  color: AppColors.brandSoft,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        currency,
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.brand,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.spaceSm),
                    Expanded(
                      child: Text(
                        currency,
                        style: AppTypography.titleSmall.copyWith(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const AppIcon(
                      AppIcons.check_circle_rounded,
                      size: 20,
                      color: AppColors.brand,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAbout(BuildContext context) => showDialog<void>(
    context: context,
    builder: (_) => const AppConfirmationDialog(
      title: 'RestroPulse',
      message:
          'See how your restaurant is really doing: sales, costs, menu and '
          'profit in one place.\n\nVersion 1.0.0',
      confirmLabel: 'Close',
      icon: AppIcons.storefront_rounded,
      showCancelButton: false,
    ),
  );

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => LogoutConfirmationDialog(
        onCancel: () => Navigator.of(dialogContext).pop(false),
        onConfirm: () => Navigator.of(dialogContext).pop(true),
      ),
    );
    if (confirmed != true || !context.mounted) return;
    if (onLogout != null) {
      onLogout!();
    } else {
      await context.read<SignOutCubit>().signOut();
    }
  }
}
