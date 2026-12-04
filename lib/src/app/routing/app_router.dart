import 'dart:convert';

import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/app/routing/app_redirect.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/app/session/app_session_controller.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_cubit.dart';
import 'package:restropulse/src/features/auth/presentation/screens/auth_screen.dart';
import 'package:restropulse/src/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:restropulse/src/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:restropulse/src/features/expenses/domain/models/expense.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expense_categories_screen.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expense_category_details_screen.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expense_details_screen.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expense_form_screen.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expense_history_screen.dart';
import 'package:restropulse/src/features/expenses/presentation/screens/expenses_screen.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/repositories/menu_repository.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_categories_screen.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_item_details_screen.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_item_form_screen.dart';
import 'package:restropulse/src/features/menu/presentation/screens/menu_screen.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/edit_restaurant/edit_restaurant_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/help_and_support/help_and_support_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/members_access_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/personal_informatin/personal_information_screen.dart';
import 'package:restropulse/src/features/profile/presentation/screen/profile_screen.dart';
import 'package:restropulse/src/features/reports/presentation/screen/reports_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/choose_country_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/create_restaurant_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/join_restaurant_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/restaurant_access_screen.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/domain/repositories/sales_repository.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_details_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_entry_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/sales_history_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/sales_screen.dart';
import 'package:restropulse/src/features/wastage/domain/models/wastage.dart';
import 'package:restropulse/src/features/wastage/presentation/screens/wastage_details_screen.dart';
import 'package:restropulse/src/features/wastage/presentation/screens/wastage_form_screen.dart';
import 'package:restropulse/src/features/wastage/presentation/screens/wastage_history_screen.dart';
import 'package:restropulse/src/features/wastage/presentation/screens/wastage_screen.dart';

import 'package:restropulse/src/features/main/presentation/screens/main_screen.dart';
import 'package:restropulse/src/features/splash/presentation/screens/splash_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter createAppRouter(AppSessionController appSessionController) {
  bool isOwner() =>
      appSessionController.restaurantAccess?.role == RestaurantRole.owner;
  return GoRouter(
    debugLogDiagnostics: kDebugMode,
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoute.splash.path,
    refreshListenable: appSessionController,
    extraCodec: const _RouteExtraCodec(),
    redirect: (context, state) =>
        appRedirect(appSessionController.status, state.matchedLocation),
    routes: [
      // Define your app routes here
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.dashboard.path,
                name: AppRoute.dashboard.name,
                builder: (context, state) => DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.sales.path,
                name: AppRoute.sales.name,
                builder: (context, state) => SalesScreen(
                  repository: sl<SalesRepository>(),
                  canManage: isOwner(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.expenses.path,
                name: AppRoute.expenses.name,
                builder: (context, state) => ExpensesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.menu.path,
                name: AppRoute.menu.name,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<MenuCubit>()..load(),
                  child: MenuScreen(useBackend: true, canManage: isOwner()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.reports.path,
                name: AppRoute.reports.name,
                builder: (context, state) => ReportsScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: AppRoute.splash.path,
        name: AppRoute.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: AppRoute.onboarding.path,
        name: AppRoute.onboarding.name,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoute.auth.path,
        name: AppRoute.auth.name,
        builder: (context, state) => const AuthScreen(),
      ),

      GoRoute(
        path: AppRoute.verifyOTP.path,
        name: AppRoute.verifyOTP.name,
        builder: (context, state) => VerifyOtpScreen(),
      ),
      GoRoute(
        path: AppRoute.restaurantAccess.path,
        name: AppRoute.restaurantAccess.name,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SignOutCubit>(),
          child: ListenableBuilder(
            listenable: appSessionController,
            builder: (context, _) => RestaurantAccessScreen(
              appStatus: appSessionController.status,
              failureMessage:
                  appSessionController.restaurantAccessFailure?.message,
              onRetry: appSessionController.refreshRestaurantAccess,
              onSignOut: () => context.read<SignOutCubit>().signOut(),
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoute.chooseCountry.path,
        name: AppRoute.chooseCountry.name,
        builder: (context, state) => const ChooseCountryScreen(),
      ),
      GoRoute(
        path: AppRoute.createRestaurant.path,
        name: AppRoute.createRestaurant.name,
        redirect: (context, state) =>
            state.extra is Country ? null : AppRoute.chooseCountry.path,
        builder: (context, state) => CreateRestaurantScreen(
          country: state.extra as Country,
          onCreated: appSessionController.refreshRestaurantAccess,
        ),
      ),
      GoRoute(
        path: AppRoute.joinRestaurant.path,
        name: AppRoute.joinRestaurant.name,
        builder: (context, state) => JoinRestaurantScreen(
          onJoined: appSessionController.refreshRestaurantAccess,
        ),
      ),

      GoRoute(
        path: AppRoute.profile.path,
        name: AppRoute.profile.name,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SignOutCubit>(),
          child: const ProfileScreen(),
        ),
      ),
      GoRoute(
        path: AppRoute.editRestaurant.path,
        name: AppRoute.editRestaurant.name,
        builder: (context, state) => const EditRestaurantScreen(),
      ),
      GoRoute(
        path: AppRoute.personalInformation.path,
        name: AppRoute.personalInformation.name,
        builder: (context, state) => const PersonalInformationScreen(),
      ),
      GoRoute(
        path: AppRoute.membersAccess.path,
        name: AppRoute.membersAccess.name,
        builder: (context, state) => const MembersAccessScreen(),
      ),
      GoRoute(
        path: AppRoute.helpSupport.path,
        name: AppRoute.helpSupport.name,
        builder: (context, state) => const HelpAndSupportScreen(),
      ),
      GoRoute(
        path: AppRoute.expenseHistory.path,
        name: AppRoute.expenseHistory.name,
        builder: (context, state) => ExpenseHistoryScreen(
          initialExpenses: state.extra as List<Expense>?,
          initialCategory: state.uri.queryParameters['category'],
        ),
      ),
      GoRoute(
        path: AppRoute.addExpense.path,
        name: AppRoute.addExpense.name,
        builder: (context, state) =>
            ExpenseFormScreen(expense: state.extra as Expense?),
      ),
      GoRoute(
        path: AppRoute.expenseDetails.path,
        name: AppRoute.expenseDetails.name,
        builder: (context, state) => ExpenseDetailsScreen(
          expense: state.extra as Expense? ?? ExpensesMockData.expenses.first,
        ),
      ),
      GoRoute(
        path: AppRoute.expenseCategoryDetails.path,
        name: AppRoute.expenseCategoryDetails.name,
        builder: (context, state) {
          final data = state.extra as ExpenseCategoryDetailsData?;
          return ExpenseCategoryDetailsScreen(
            category:
                data?.category ??
                ExpensesMockData.categorySummaries(ExpensePeriod.month).first,
            period: data?.period ?? ExpensePeriod.month,
          );
        },
      ),
      GoRoute(
        path: AppRoute.expenseCategories.path,
        name: AppRoute.expenseCategories.name,
        builder: (context, state) => const ExpenseCategoriesScreen(),
      ),
      GoRoute(
        path: AppRoute.wastage.path,
        name: AppRoute.wastage.name,
        builder: (context, state) => const WastageScreen(),
      ),
      GoRoute(
        path: AppRoute.wastageHistory.path,
        name: AppRoute.wastageHistory.name,
        builder: (context, state) => WastageHistoryScreen(
          initialEntries: state.extra as List<WastageEntry>?,
        ),
      ),
      GoRoute(
        path: AppRoute.recordWastage.path,
        name: AppRoute.recordWastage.name,
        builder: (context, state) =>
            WastageFormScreen(entry: state.extra as WastageEntry?),
      ),
      GoRoute(
        path: AppRoute.wastageDetails.path,
        name: AppRoute.wastageDetails.name,
        builder: (context, state) => WastageDetailsScreen(
          entry: state.extra as WastageEntry? ?? WastageMockData.entries.first,
        ),
      ),
      GoRoute(
        path: AppRoute.addMenuItem.path,
        name: AppRoute.addMenuItem.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.menu.path,
        builder: (context, state) => MenuItemFormScreen(
          item: state.extra as MenuItem?,
          useBackend: true,
        ),
      ),
      GoRoute(
        path: AppRoute.menuItemDetails.path,
        name: AppRoute.menuItemDetails.name,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is MenuItemDetailsData) {
            return MenuItemDetailsScreen(
              item: extra.item,
              period: extra.period,
              repository: sl<MenuRepository>(),
              periodLabel: extra.periodLabel,
              demandMultiplier: extra.demandMultiplier,
              canManage: isOwner(),
            );
          }
          return MenuItemDetailsScreen(
            item: extra as MenuItem? ?? MenuMockData.items.first,
            canManage: isOwner(),
          );
        },
      ),
      GoRoute(
        path: AppRoute.menuCategories.path,
        name: AppRoute.menuCategories.name,
        builder: (context, state) =>
            MenuCategoriesScreen(useBackend: true, canManage: isOwner()),
      ),
      GoRoute(
        path: AppRoute.addOrder.path,
        name: AppRoute.addOrder.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.sales.path,
        builder: (context, state) =>
            OrderEntryScreen(repository: sl<SalesRepository>()),
      ),
      GoRoute(
        path: AppRoute.batchEntry.path,
        name: AppRoute.batchEntry.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.sales.path,
        builder: (context, state) => OrderEntryScreen(
          isBatchMode: true,
          repository: sl<SalesRepository>(),
        ),
      ),
      GoRoute(
        path: AppRoute.orderDetails.path,
        name: AppRoute.orderDetails.name,
        builder: (context, state) {
          final order = state.extra as SalesOrder?;
          return OrderDetailsScreen(
            order: order ?? SalesMockData.todayOrders.first,
            canManage: order == null || order.id.startsWith('order-'),
          );
        },
      ),
      GoRoute(
        path: AppRoute.salesHistory.path,
        name: AppRoute.salesHistory.name,
        builder: (context, state) =>
            SalesHistoryScreen(repository: sl<SalesRepository>()),
      ),
    ],
  );
}

/// Converts typed route payloads to values the platform can serialize.
final class _RouteExtraCodec extends Codec<Object?, Object?> {
  const _RouteExtraCodec();

  @override
  Converter<Object?, Object?> get encoder => const _RouteExtraEncoder();

  @override
  Converter<Object?, Object?> get decoder => const _RouteExtraDecoder();
}

final class _RouteExtraEncoder extends Converter<Object?, Object?> {
  const _RouteExtraEncoder();

  @override
  Object? convert(Object? input) {
    if (input is MenuItemDetailsData) {
      return <String, Object?>{
        r'$type': 'menuItemDetails',
        'item': convert(input.item),
        'period': input.period.name,
        'periodLabel': input.periodLabel,
        'demandMultiplier': input.demandMultiplier,
      };
    }
    if (input is MenuItem) {
      return <String, Object?>{
        r'$type': 'menuItem',
        'id': input.id,
        'name': input.name,
        'category': input.category,
        'categoryId': input.categoryId,
        'sellingPrice': input.sellingPrice,
        'estimatedCost': input.estimatedCost,
        'hasEstimatedCost': input.hasEstimatedCost,
        'unitsSold': input.unitsSold,
        'revenue': input.revenue,
        'historicalCost': input.historicalCost,
        'ordersContainingItem': input.ordersContainingItem,
        'notes': input.notes,
        'imagePath': input.imagePath,
      };
    }
    if (input is! Country) return input;
    return <String, Object?>{
      r'$type': 'country',
      'code': input.code,
      'name': input.name,
      'flag': input.flag,
      'currencyCodes': input.currencyCodes,
      'defaultCurrencyCode': input.defaultCurrencyCode,
    };
  }
}

final class _RouteExtraDecoder extends Converter<Object?, Object?> {
  const _RouteExtraDecoder();

  @override
  Object? convert(Object? input) {
    if (input is! Map) return input;
    return switch (input[r'$type']) {
      'country' => Country(
        code: input['code'] as String,
        name: input['name'] as String,
        flag: input['flag'] as String,
        currencyCodes: (input['currencyCodes'] as List).cast<String>(),
        defaultCurrencyCode: input['defaultCurrencyCode'] as String?,
      ),
      'menuItem' => MenuItem(
        id: input['id'] as String,
        name: input['name'] as String,
        category: input['category'] as String,
        categoryId: input['categoryId'] as String?,
        sellingPrice: (input['sellingPrice'] as num).toDouble(),
        estimatedCost: (input['estimatedCost'] as num).toDouble(),
        hasEstimatedCost: input['hasEstimatedCost'] as bool? ?? true,
        unitsSold: input['unitsSold'] as int,
        revenue: (input['revenue'] as num).toDouble(),
        historicalCost: (input['historicalCost'] as num).toDouble(),
        ordersContainingItem: input['ordersContainingItem'] as int,
        notes: input['notes'] as String?,
        imagePath: input['imagePath'] as String?,
      ),
      'menuItemDetails' => MenuItemDetailsData(
        item: convert(input['item']) as MenuItem,
        period: input['period'] == null
            ? MenuAnalysisPeriod.month
            : MenuAnalysisPeriod.values.byName(input['period'] as String),
        periodLabel: input['periodLabel'] as String,
        demandMultiplier: (input['demandMultiplier'] as num).toDouble(),
      ),
      _ => input,
    };
  }
}
