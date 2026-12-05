import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/shared/icons/app_icons.dart';
import 'package:restropulse/src/core/shared/widgets/app_state_message.dart';

/// Shows [child] (the main tabs) only once the restaurant context is loaded,
/// so every screen inside can rely on the restaurant's date and currency.
class RestaurantContextGate extends StatefulWidget {
  const RestaurantContextGate({required this.child, super.key});

  final Widget child;

  @override
  State<RestaurantContextGate> createState() => _RestaurantContextGateState();
}

class _RestaurantContextGateState extends State<RestaurantContextGate> {
  @override
  void initState() {
    super.initState();
    // A fresh shell means a fresh sign-in: always load this account's own
    // restaurant rather than reusing a previous one.
    context.read<RestaurantContextCubit>()
      ..clear()
      ..load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantContextCubit, RestaurantContextState>(
      buildWhen: (previous, current) =>
          (previous.context == null) != (current.context == null) ||
          previous.status != current.status,
      builder: (context, state) {
        if (state.context != null) return widget.child;
        if (state.status == RestaurantContextStatus.failure) {
          return Scaffold(
            body: Center(
              child: AppStateMessage(
                icon: AppIcons.cloud_off_rounded,
                title: 'Could not load your restaurant',
                message:
                    state.message ?? 'Check your connection and try again.',
                actions: [
                  FilledButton(
                    onPressed: () =>
                        context.read<RestaurantContextCubit>().load(),
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}
