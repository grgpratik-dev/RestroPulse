import 'package:restropulse/src/features/profile/presentation/cubits/profile_completion_cubit.dart';
import 'package:restropulse/src/features/menu/domain/usecases/remove_menu_item_photo_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/upload_menu_item_photo_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_pulse_snapshot_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_top_dishes_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/upload_expense_receipt_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/remove_expense_receipt_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_receipt_url_usecase.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_receipt_cubit.dart';
import 'package:restropulse/src/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:restropulse/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:restropulse/src/features/profile/domain/repositories/profile_repository.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/get_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_account_profile_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/save_restaurant_details_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/send_problem_report_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_avatar_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/delete_account_cubit.dart';
import 'package:restropulse/src/features/profile/domain/usecases/upload_restaurant_logo_usecase.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/personal_info_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/report_problem_cubit.dart';
import 'package:restropulse/src/features/insights/data/datasources/insights_remote_datasource.dart';
import 'package:restropulse/src/features/insights/data/repositories/insights_repository_impl.dart';
import 'package:restropulse/src/features/insights/domain/repositories/insights_repository.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_drivers_usecase.dart';
import 'package:restropulse/src/features/insights/domain/usecases/get_insights_overview_usecase.dart';
import 'package:restropulse/src/features/insights/presentation/cubits/insights_cubit.dart';
import 'package:restropulse/src/features/costs/data/datasources/expenses_remote_datasource.dart';
import 'package:restropulse/src/features/costs/data/datasources/wastage_remote_datasource.dart';
import 'package:restropulse/src/features/costs/data/repositories/expenses_repository_impl.dart';
import 'package:restropulse/src/features/costs/data/repositories/wastage_repository_impl.dart';
import 'package:restropulse/src/features/costs/domain/repositories/expenses_repository.dart';
import 'package:restropulse/src/features/costs/domain/repositories/wastage_repository.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/delete_wastage_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_categories_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expense_summary_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_by_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_expenses_page_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_by_reason_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_page_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_wastage_summary_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_category_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_expense_usecase.dart';
import 'package:restropulse/src/features/costs/domain/usecases/save_wastage_usecase.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_categories_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_form_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expenses_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_form_cubit.dart';
import 'package:flutter/material.dart' show DateTimeRange;
import 'package:restropulse/src/features/menu/presentation/menu_item_details_args.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_categories_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_details_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_form_cubit.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/delete_menu_item_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_categories_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_item_performance_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_items_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/get_menu_summary_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_category_usecase.dart';
import 'package:restropulse/src/features/menu/domain/usecases/save_menu_item_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_orders_page_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_by_channel_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_summary_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sales_trend_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/get_sellable_items_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/delete_order_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_batch_usecase.dart';
import 'package:restropulse/src/features/sales/domain/usecases/update_order_usecase.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_details_cubit.dart';
import 'package:restropulse/src/features/sales/domain/usecases/save_order_usecase.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_entry_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/sales_cubit.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/features/restaurant_access/domain/usecases/get_restaurant_context_usecase.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/access_management_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/repositories/access_management_repository_impl.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/access_management_repository.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/join_restaurant/join_restaurant_cubit.dart';
import 'package:restropulse/src/app/cubits/members_access/members_access_cubit.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/create_restaurant_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/repositories/create_restaurant_repository_impl.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/create_restaurant_repository.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/create_restaurant/create_restaurant_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:restropulse/src/features/restaurant_access/data/repositories/country_repository_impl.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/country_repository.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/choose_country/choose_country_cubit.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/cubits/restaurant_access/restaurant_access_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restropulse/src/app/session/app_session_controller.dart';
import 'package:restropulse/src/core/services/google/google_service.dart';
import 'package:restropulse/src/core/services/network/internet_connection_service.dart';
import 'package:restropulse/src/core/services/timezone/timezone_service.dart';
import 'package:restropulse/src/core/services/supabase/supabase_service.dart';
import 'package:restropulse/src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:restropulse/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:restropulse/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:restropulse/src/features/auth/domain/usecases/request_otp_usecase.dart';
import 'package:restropulse/src/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:restropulse/src/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:restropulse/src/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:restropulse/src/features/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_cubit.dart';
import 'package:restropulse/src/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/datasources/restaurant_access_remote_datasource.dart';
import 'package:restropulse/src/features/restaurant_access/data/repositories/restaurant_access_repository_impl.dart';
import 'package:restropulse/src/features/restaurant_access/domain/repositories/restaurant_access_repository.dart';
import 'package:restropulse/src/features/restaurant_access/domain/usecases/get_current_restaurant_access_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/services/media/image_picker_service.dart';
import 'package:restropulse/src/core/services/storage/secure_storage_service.dart';
import 'package:restropulse/src/core/services/storage/shared_preferences_service.dart';
import 'package:restropulse/src/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:restropulse/src/features/menu/data/datasources/menu_remote_datasource.dart';
import 'package:restropulse/src/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/sales/data/datasources/sales_remote_datasource.dart';
import 'package:restropulse/src/features/sales/data/repositories/sales_repository_impl.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';

// create global get_it(service locator) instance
final sl = GetIt.instance;

void initGetIt() {
  // Register your dependencies here
  // Example:
  // sl.registerLazySingleton<YourService>(() => YourServiceImpl());

  serviceDependencies();
  datasourceDependencies();
  repositoryDependencies();
  usecaseDependencies();
  blocDependencies();
}

// grouping dependencies based on service, datasource, repository, usecase, bloc.

void serviceDependencies() {
  sl.registerLazySingleton<SupabaseService>(() => SupabaseService());
  sl.registerLazySingleton<GoogleService>(() => GoogleService());
  sl.registerLazySingleton<TimezoneService>(TimezoneService.new);
  sl.registerLazySingleton<InternetConnectionService>(
    InternetConnectionService.new,
  );

  sl.registerLazySingleton<AppSessionController>(
    () => AppSessionController(
      supabaseService: sl(),
      onboardingLocalDataSource: sl(),
      getCurrentRestaurantAccess: sl(),
    ),
  );

  sl.registerLazySingleton<ImagePickerService>(
    () => ImagePickerService(ImagePicker()),
  );
  sl.registerLazySingleton<SharedPreferencesService>(
    () => SharedPreferencesService(SharedPreferencesAsync()),
  );
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(const FlutterSecureStorage()),
  );
}

void datasourceDependencies() {
  sl
    ..registerLazySingleton<ExpensesRemoteDatasource>(
      () => ExpensesRemoteDatasourceImpl(sl()),
    )
    ..registerLazySingleton<WastageRemoteDatasource>(
      () => WastageRemoteDatasourceImpl(sl()),
    );
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<InsightsRemoteDatasource>(
    () => InsightsRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<SalesRemoteDatasource>(
    () => SalesRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<AccessManagementRemoteDatasource>(
    () => AccessManagementRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<CreateRestaurantRemoteDatasource>(
    () => CreateRestaurantRemoteDatasourceImpl(sl()),
  );
  // Register your datasource dependencies here
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<RestaurantAccessRemoteDatasource>(
    () => RestaurantAccessRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<MenuRemoteDatasource>(
    () => MenuRemoteDatasourceImpl(sl()),
  );
}

void repositoryDependencies() {
  sl
    ..registerLazySingleton<ExpensesRepository>(
      () => ExpensesRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton<WastageRepository>(
      () => WastageRepositoryImpl(sl(), sl()),
    );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<InsightsRepository>(
    () => InsightsRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<SalesRepository>(
    () => SalesRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<AccessManagementRepository>(
    () => AccessManagementRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<CreateRestaurantRepository>(
    () => CreateRestaurantRepositoryImpl(sl(), sl(), sl()),
  );
  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(rootBundle),
  );
  // Register your repository dependencies here
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<RestaurantAccessRepository>(
    () => RestaurantAccessRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<MenuRepository>(
    () => MenuRepositoryImpl(sl(), sl()),
  );
}

void usecaseDependencies() {
  // Register your usecase dependencies here
  sl.registerLazySingleton<RequestOtpUsecase>(() => RequestOtpUsecase(sl()));

  sl.registerLazySingleton<VerifyOtpUsecase>(() => VerifyOtpUsecase(sl()));
  sl.registerLazySingleton<SignOutUsecase>(() => SignOutUsecase(sl()));
  sl.registerLazySingleton<SignInWithGoogleUsecase>(
    () => SignInWithGoogleUsecase(sl()),
  );
  sl
    ..registerLazySingleton(() => GetSellableItemsUsecase(sl()))
    ..registerLazySingleton(() => GetSalesSummaryUsecase(sl()))
    ..registerLazySingleton(() => GetSalesByChannelUsecase(sl()))
    ..registerLazySingleton(() => GetSalesTrendUsecase(sl()))
    ..registerLazySingleton(() => GetOrdersPageUsecase(sl()))
    ..registerLazySingleton(() => SaveOrderUsecase(sl()))
    ..registerLazySingleton(() => SaveOrderBatchUsecase(sl()))
    ..registerLazySingleton(() => UpdateOrderUsecase(sl()))
    ..registerLazySingleton(() => DeleteOrderUsecase(sl()));
  sl
    ..registerLazySingleton(() => GetMenuCategoriesUsecase(sl()))
    ..registerLazySingleton(() => GetMenuItemsUsecase(sl()))
    ..registerLazySingleton(() => GetMenuSummaryUsecase(sl()))
    ..registerLazySingleton(() => GetMenuItemPerformanceUsecase(sl()))
    ..registerLazySingleton(() => SaveMenuItemUsecase(sl()))
    ..registerLazySingleton(() => UploadMenuItemPhotoUsecase(sl()))
    ..registerLazySingleton(() => RemoveMenuItemPhotoUsecase(sl()))
    ..registerLazySingleton(() => DeleteMenuItemUsecase(sl()))
    ..registerLazySingleton(() => SaveMenuCategoryUsecase(sl()))
    ..registerLazySingleton(() => DeleteMenuCategoryUsecase(sl()));
  sl
    ..registerLazySingleton(() => GetExpenseSummaryUsecase(sl()))
    ..registerLazySingleton(() => GetExpensesByCategoryUsecase(sl()))
    ..registerLazySingleton(() => GetExpensesPageUsecase(sl()))
    ..registerLazySingleton(() => GetExpenseCategoriesUsecase(sl()))
    ..registerLazySingleton(() => SaveExpenseUsecase(sl()))
    ..registerLazySingleton(() => DeleteExpenseUsecase(sl()))
    ..registerLazySingleton(() => SaveExpenseCategoryUsecase(sl()))
    ..registerLazySingleton(() => DeleteExpenseCategoryUsecase(sl()))
    ..registerLazySingleton(() => UploadExpenseReceiptUsecase(sl()))
    ..registerLazySingleton(() => RemoveExpenseReceiptUsecase(sl()))
    ..registerLazySingleton(() => GetReceiptUrlUsecase(sl()))
    ..registerLazySingleton(() => GetWastageSummaryUsecase(sl()))
    ..registerLazySingleton(() => GetWastageByReasonUsecase(sl()))
    ..registerLazySingleton(() => GetWastagePageUsecase(sl()))
    ..registerLazySingleton(() => SaveWastageUsecase(sl()))
    ..registerLazySingleton(() => DeleteWastageUsecase(sl()));
  sl
    ..registerLazySingleton(() => GetTopDishesUsecase(sl()))
    ..registerLazySingleton(() => GetPulseSnapshotUsecase(sl()))
    ..registerLazySingleton(() => GetInsightsOverviewUsecase(sl()))
    ..registerLazySingleton(() => GetInsightsDriversUsecase(sl()))
    ..registerLazySingleton(() => GetRestaurantDetailsUsecase(sl()))
    ..registerLazySingleton(() => SaveRestaurantDetailsUsecase(sl()))
    ..registerLazySingleton(() => UploadRestaurantLogoUsecase(sl()))
    ..registerLazySingleton(() => GetAccountProfileUsecase(sl()))
    ..registerLazySingleton(() => SaveAccountProfileUsecase(sl()))
    ..registerLazySingleton(() => UploadAvatarUsecase(sl()))
    ..registerLazySingleton(() => DeleteAccountUsecase(sl()))
    ..registerLazySingleton(() => SendProblemReportUsecase(sl()));
  sl.registerLazySingleton<GetRestaurantContextUsecase>(
    () => GetRestaurantContextUsecase(sl()),
  );
  sl.registerLazySingleton<GetCurrentRestaurantAccessUsecase>(
    () => GetCurrentRestaurantAccessUsecase(sl()),
  );
}

void blocDependencies() {
  sl.registerFactory<JoinRestaurantCubit>(() => JoinRestaurantCubit(sl()));
  sl.registerFactory<MembersAccessCubit>(() => MembersAccessCubit(sl()));
  sl.registerFactory<CreateRestaurantCubit>(
    () => CreateRestaurantCubit(sl(), sl()),
  );
  sl.registerFactory<ChooseCountryCubit>(() => ChooseCountryCubit(sl()));
  // Register your bloc dependencies here

  sl.registerFactory<ImagePickerBloc>(
    () => ImagePickerBloc(sl<ImagePickerService>()),
  );
  sl.registerFactory<OnboardingBloc>(() => OnboardingBloc());

  sl.registerFactory<AuthCubit>(() => AuthCubit(sl(), sl(), sl()));
  sl.registerFactory<SignOutCubit>(() => SignOutCubit(sl()));
  sl.registerFactory<RestaurantContextCubit>(
    () => RestaurantContextCubit(sl()),
  );
  sl.registerFactory<RestaurantAccessCubit>(() => RestaurantAccessCubit(sl()));
  // Menu cubits that read periods take the restaurant's local date.
  sl
    ..registerFactoryParam<MenuCubit, DateTime, void>(
      (today, _) => MenuCubit(sl(), sl(), sl(), today: today),
    )
    ..registerFactoryParam<MenuItemDetailsCubit, MenuItemDetailsArgs, void>(
      (args, _) => MenuItemDetailsCubit(
        sl(),
        item: args.item,
        range: DateTimeRange(start: args.start, end: args.end),
      ),
    )
    ..registerFactory(() => MenuCategoriesCubit(sl(), sl(), sl()))
    ..registerFactory(() => MenuItemFormCubit(sl(), sl(), sl(), sl(), sl()));
  sl
    ..registerFactory(() => OrderEntryCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => OrderDetailsCubit(sl()))
    // Periods end on the restaurant's local date.
    ..registerFactoryParam<SalesCubit, DateTime, void>(
      (today, _) => SalesCubit(sl(), sl(), sl(), sl(), sl(), today: today),
    );
  sl
    // Periods end on the restaurant's local date.
    ..registerFactory(() => ProfileCubit(sl(), sl()))
    ..registerFactory(() => ProfileCompletionCubit(sl(), sl()))
    ..registerFactory(() => DeleteAccountCubit(sl()))
    ..registerFactory(() => EditRestaurantCubit(sl(), sl(), sl()))
    ..registerFactory(() => PersonalInfoCubit(sl(), sl(), sl()))
    ..registerFactory(() => ReportProblemCubit(sl()))
    ..registerFactoryParam<InsightsCubit, DateTime, void>(
      (today, _) => InsightsCubit(sl(), sl(), sl(), today: today),
    )
    ..registerFactoryParam<ExpensesCubit, DateTime, void>(
      (today, _) => ExpensesCubit(sl(), sl(), sl(), sl(), today: today),
    )
    ..registerFactoryParam<WastageCubit, DateTime, void>(
      (today, _) => WastageCubit(sl(), sl(), sl(), sl(), today: today),
    )
    ..registerFactory(
      () => ExpenseFormCubit(sl(), sl(), sl(), sl(), sl(), sl()),
    )
    ..registerFactory(() => ExpenseReceiptCubit(sl()))
    ..registerFactory(() => WastageFormCubit(sl()))
    ..registerFactory(() => ExpenseCategoriesCubit(sl(), sl(), sl()));
}
