import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/core/shared/helpers/photo_pair.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/country_repository.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/create_restaurant_repository.dart';

part 'create_restaurant_cubit.freezed.dart';

@freezed
abstract class CreateRestaurantState with _$CreateRestaurantState {
  const factory CreateRestaurantState({
    @Default(false) bool loading,
    @Default(false) bool success,
    String? restaurantId,
    String? message,

    /// Chosen at setup and locked afterwards: changing either later would
    /// relabel or re-slice every past record.
    String? currencyCode,
    String? timezone,

    /// What the pickers offer. The chosen country's currencies come first.
    @Default(<String>[]) List<String> currencies,
    @Default(<String>[]) List<String> timezones,
  }) = _CreateRestaurantState;
}

final class CreateRestaurantCubit extends Cubit<CreateRestaurantState> {
  CreateRestaurantCubit(this._repository, this._countryRepository)
    : super(const CreateRestaurantState());

  final CreateRestaurantRepository _repository;
  final CountryRepository _countryRepository;

  /// Suggests the country's currency and the device's timezone, and loads
  /// the lists the Owner can pick from instead.
  Future<void> loadOptions(Country country) async {
    final countryCurrencies = country.currencyCodes;
    emit(
      state.copyWith(
        currencyCode:
            country.defaultCurrencyCode ?? countryCurrencies.firstOrNull,
        currencies: countryCurrencies,
      ),
    );

    final countries = await _countryRepository.getCountries();
    if (isClosed) return;
    countries.fold((_) {}, (all) {
      final others = {
        for (final c in all) ...c.currencyCodes,
      }.difference(countryCurrencies.toSet()).toList()..sort();
      emit(state.copyWith(currencies: [...countryCurrencies, ...others]));
    });

    final timezones = await _repository.getTimezoneOptions();
    if (isClosed) return;
    timezones.fold(
      (failure) => emit(
        state.copyWith(
          message: 'Could not read your device timezone. Choose one below.',
        ),
      ),
      (options) => emit(
        state.copyWith(
          timezone: state.timezone ?? options.device,
          timezones: options.all,
        ),
      ),
    );
  }

  void selectCurrency(String currencyCode) {
    if (state.restaurantId != null) return;
    emit(state.copyWith(currencyCode: currencyCode));
  }

  void selectTimezone(String timezone) {
    if (state.restaurantId != null) return;
    emit(state.copyWith(timezone: timezone, message: null));
  }

  Future<void> submit({
    required Country country,
    required String name,
    required String address,
    required String phone,
    PhotoPair? logo,
  }) async {
    if (state.loading || state.success) return;
    final currency = state.currencyCode;
    if (currency == null) {
      emit(state.copyWith(message: 'Choose a currency for your restaurant.'));
      return;
    }
    final timezone = state.timezone;
    if (timezone == null) {
      emit(state.copyWith(message: 'Choose a timezone for your restaurant.'));
      return;
    }
    emit(state.copyWith(loading: true, message: null));
    var id = state.restaurantId;
    if (id == null) {
      final result = await _repository.create(
        name: name,
        countryCode: country.code,
        currencyCode: currency,
        timezone: timezone,
        address: address,
        phone: phone,
      );
      if (isClosed) return;
      result.fold(
        (failure) =>
            emit(state.copyWith(loading: false, message: failure.message)),
        (value) => id = value,
      );
      if (id == null) return;
      emit(state.copyWith(restaurantId: id));
    }
    if (logo != null) {
      final result = await _repository.uploadLogo(id!, logo);
      if (isClosed) return;
      if (result.isLeft()) {
        // The restaurant exists by now, so say so rather than the raw upload
        // error: the screen offers retry or continuing without a logo.
        emit(
          state.copyWith(
            loading: false,
            message:
                'Your restaurant was created, but the logo could not be saved. '
                'Retry or continue without it.',
          ),
        );
        return;
      }
    }
    emit(state.copyWith(loading: false, success: true));
  }

  void continueWithoutLogo() {
    if (!state.loading && state.restaurantId != null) {
      emit(state.copyWith(success: true, message: null));
    }
  }
}
