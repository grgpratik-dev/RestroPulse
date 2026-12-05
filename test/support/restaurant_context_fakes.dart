import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/core/error/failure.dart';
import 'package:restropulse/src/core/shared/widgets/currency_scope.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';
import 'package:restropulse/src/features/restaurant_access/domain/usecases/get_restaurant_context_usecase.dart';

/// The restaurant date the Sales and Menu tests run on.
final testRestaurantDate = DateTime(2026, 8, 16);

/// A loaded [RestaurantContextCubit] for a Nepal restaurant on
/// [testRestaurantDate].
Future<RestaurantContextCubit> loadedRestaurantContext() async {
  final cubit = RestaurantContextCubit(
    GetRestaurantContextUsecase(_ContextRepository()),
  );
  await cubit.load();
  return cubit;
}

/// Provides [context] and the "Rs" currency the way `App` does.
Widget withRestaurantContext(RestaurantContextCubit context, Widget child) =>
    BlocProvider.value(
      value: context,
      child: CurrencyScope(symbol: 'Rs', child: child),
    );

final class _ContextRepository implements RestaurantAccessRepository {
  @override
  Future<Either<Failure, RestaurantContext>> getRestaurantContext() async =>
      right(
        RestaurantContext(
          restaurantId: 'restaurant-1',
          restaurantName: 'Sim Caf',
          localDate: testRestaurantDate,
          currencyCode: 'NPR',
          timezone: 'Asia/Kathmandu',
        ),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
