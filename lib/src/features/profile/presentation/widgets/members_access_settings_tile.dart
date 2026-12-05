import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/cubits/members_access/members_access_cubit.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/settings_tile.dart';

/// Members & Access with live counts; reloads them on return.
class MembersAccessSettingsTile extends StatelessWidget {
  const MembersAccessSettingsTile({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<MembersAccessCubit, MembersAccessState>(
        builder: (context, state) {
          final data = state.data;
          final String subtitle;
          if (state.loading) {
            subtitle = 'Loading members…';
          } else if (state.message != null || data == null) {
            subtitle = 'Counts unavailable · Tap to view access';
          } else {
            final members = data.members.length;
            final requests = data.requests.length;
            final memberLabel =
                '$members ${members == 1 ? 'member' : 'members'}';
            // Only mention requests when there are some to review.
            subtitle = data.isOwner && requests > 0
                ? '$memberLabel · $requests pending '
                      '${requests == 1 ? 'request' : 'requests'}'
                : memberLabel;
          }
          return SettingsTile(
            icon: AppIcons.group_outlined,
            title: 'Members & access',
            subtitle: subtitle,
            onTap: () async {
              final cubit = context.read<MembersAccessCubit>();
              await context.pushNamed(AppRoute.membersAccess.name);
              if (!context.mounted) return;
              await cubit.load();
            },
          );
        },
      );
}
