import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/usecases/usecase.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_restaurant_details_usecase.dart';

part 'profile_cubit.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(true) bool loading,
    RestaurantDetails? restaurant,
    AccountProfile? account,
  }) = _ProfileState;
}

/// The Profile header: the restaurant's logo and the signed-in person.
/// A failure leaves the header on the restaurant name it already knows.
final class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._getRestaurant, this._getAccount)
    : super(const ProfileState());

  final GetRestaurantDetailsUsecase _getRestaurant;
  final GetAccountProfileUsecase _getAccount;

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    final (restaurant, account) = await (
      _getRestaurant(NoParams()),
      _getAccount(NoParams()),
    ).wait;
    if (isClosed) return;
    emit(
      state.copyWith(
        loading: false,
        restaurant: restaurant.getRight().toNullable() ?? state.restaurant,
        account: account.getRight().toNullable() ?? state.account,
      ),
    );
  }
}
