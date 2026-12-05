import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_completion_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/complete_profile_sheet.dart';

/// Around the main tabs: once per launch, if the signed-in person has no
/// name, asks for it (Members & Access shows it to the team). Skipping is
/// fine; Profile keeps a reminder until a name is set.
class ProfileCompletionPrompt extends StatelessWidget {
  const ProfileCompletionPrompt({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileCompletionCubit>()..check(),
      child: BlocListener<ProfileCompletionCubit, ProfileCompletionState>(
        // Only the first "needs a name" answer opens the sheet.
        listenWhen: (previous, current) =>
            !previous.needsName &&
            current.needsName &&
            current.submit == ProfileCompletionSubmit.idle,
        listener: (context, _) => showCompleteProfileSheet(context),
        child: child,
      ),
    );
  }
}
