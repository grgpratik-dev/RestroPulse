import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/currency_symbol.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_context.dart';
import 'package:restropulse/src/features/restaurant_access/domain/usecases/get_restaurant_context_usecase.dart';

part 'restaurant_context_cubit.freezed.dart';

enum RestaurantContextStatus { initial, loading, loaded, failure }

@freezed
abstract class RestaurantContextState with _$RestaurantContextState {
  const RestaurantContextState._();

  const factory RestaurantContextState({
    @Default(RestaurantContextStatus.initial) RestaurantContextStatus status,
    RestaurantContext? context,
    String? message,
  }) = _RestaurantContextState;

  /// The restaurant's current date; only valid once [status] is loaded.
  DateTime get localDate {
    final value = context?.localDate;
    if (value == null) {
      throw StateError('Restaurant context is not loaded yet.');
    }
    return value;
  }

  String get currencySymbol {
    final code = context?.currencyCode;
    return code == null ? '' : currencySymbolFor(code);
  }
}

/// App-wide restaurant context: local date and currency.
///
/// Shared by Menu, Sales and later modules, so it lives in `app/` (CLAUDE.md:
/// state used by several features). `RestaurantContextGate` loads it before
/// the main tabs show; pull-to-refresh reloads it so "today" rolls over at
/// the restaurant's midnight.
final class RestaurantContextCubit extends Cubit<RestaurantContextState> {
  RestaurantContextCubit(this._getRestaurantContext)
    : super(const RestaurantContextState());

  final GetRestaurantContextUsecase _getRestaurantContext;

  Future<void> load() async {
    emit(state.copyWith(status: RestaurantContextStatus.loading));
    final result = await _getRestaurantContext(NoParams());
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: state.context == null
              ? RestaurantContextStatus.failure
              : RestaurantContextStatus.loaded,
          message: failure.message,
        ),
        (context) => RestaurantContextState(
          status: RestaurantContextStatus.loaded,
          context: context,
        ),
      ),
    );
  }

  /// Forget the restaurant (sign-out) so the next account loads its own.
  void clear() => emit(const RestaurantContextState());
}
