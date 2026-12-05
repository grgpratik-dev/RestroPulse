import 'dart:convert';

import 'package:restropulse/src/features/restaurant_access/domain/entities/country.dart';
import 'package:restropulse/src/features/restaurant_access/domain/entities/restaurant_access.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/app/routing/app_redirect.dart';
import 'package:restropulse/src/app/wrappers/profile_completion_prompt.dart';
import 'package:restropulse/src/app/wrappers/restaurant_context_gate.dart';
import 'package:restropulse/src/app/routing/app_route.dart';
import 'package:restropulse/src/core/shared/legal/legal_document_screen.dart';
import 'package:restropulse/src/core/shared/legal/privacy_policy.dart';
import 'package:restropulse/src/core/shared/legal/terms_of_service.dart';
import 'package:restropulse/src/app/session/app_session_controller.dart';
import 'package:restropulse/src/app/cubits/restaurant_context/restaurant_context_cubit.dart';
import 'package:restropulse/src/app/cubits/sign_out/sign_out_cubit.dart';
import 'package:restropulse/src/features/auth/presentation/screens/auth_screen.dart';
import 'package:restropulse/src/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:restropulse/src/features/costs/domain/entities/expense.dart';
import 'package:restropulse/src/features/costs/domain/entities/wastage.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_categories_cubit.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_form_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expense_receipt_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/expenses_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/cubits/wastage_form_cubit.dart';
import 'package:restropulse/src/features/costs/presentation/screens/costs_screen.dart';
import 'package:restropulse/src/features/costs/presentation/screens/expense_categories_screen.dart';
import 'package:restropulse/src/features/costs/presentation/screens/expense_details_screen.dart';
import 'package:restropulse/src/features/costs/presentation/screens/expense_form_screen.dart';
import 'package:restropulse/src/features/costs/presentation/screens/wastage_details_screen.dart';
import 'package:restropulse/src/features/costs/presentation/screens/wastage_form_screen.dart';
import 'package:restropulse/src/features/costs/presentation/widgets/costs_segment_switch.dart';
import 'package:restropulse/src/features/menu/domain/models/menu_item.dart';
import 'package:restropulse/src/features/menu/domain/entities/menu_performance.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_categories_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_details_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/cubit/menu_item_form_cubit.dart';
import 'package:restropulse/src/features/menu/presentation/menu_item_details_args.dart';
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
import 'package:restropulse/src/features/profile/presentation/cubits/edit_restaurant_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/personal_info_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:restropulse/src/features/profile/presentation/screen/profile_screen.dart';
import 'package:restropulse/src/features/insights/presentation/cubits/insights_cubit.dart';
import 'package:restropulse/src/features/insights/presentation/screens/insights_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/choose_country_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/create_restaurant_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/join_restaurant_screen.dart';
import 'package:restropulse/src/features/restaurant_access/presentation/screens/restaurant_access_screen.dart';
import 'package:restropulse/src/features/sales/domain/models/sales_order.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_details_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/order_entry_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/cubits/sales_cubit.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_details_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/order_entry_screen.dart';
import 'package:restropulse/src/features/sales/presentation/screens/sales_screen.dart';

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
        builder: (context, state, navigationShell) => RestaurantContextGate(
          child: ProfileCompletionPrompt(
            child: MainScreen(navigationShell: navigationShell),
          ),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.sales.path,
                name: AppRoute.sales.name,
                builder: (context, state) => BlocProvider(
                  create: (_) =>
                      sl<SalesCubit>(param1: _localDate(context))..load(),
                  child: SalesScreen(canManage: isOwner()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.costs.path,
                name: AppRoute.costs.name,
                builder: (context, state) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) =>
                          sl<ExpensesCubit>(param1: _localDate(context))
                            ..load(),
                    ),
                    BlocProvider(
                      create: (_) =>
                          sl<WastageCubit>(param1: _localDate(context))..load(),
                    ),
                  ],
                  child: CostsScreen(
                    canManage: isOwner(),
                    // `?segment=wastage` opens the Wastage side.
                    initialSegment:
                        state.uri.queryParameters['segment'] == 'wastage'
                        ? CostsSegment.wastage
                        : CostsSegment.expenses,
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.menu.path,
                name: AppRoute.menu.name,
                builder: (context, state) => BlocProvider(
                  create: (_) =>
                      sl<MenuCubit>(param1: _localDate(context))..load(),
                  child: MenuScreen(canManage: isOwner()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.insights.path,
                name: AppRoute.insights.name,
                builder: (context, state) => BlocProvider(
                  create: (_) =>
                      sl<InsightsCubit>(param1: _localDate(context))..load(),
                  child: const InsightsScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.profile.path,
                name: AppRoute.profile.name,
                builder: (context, state) => MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (_) => sl<SignOutCubit>()),
                    BlocProvider(create: (_) => sl<ProfileCubit>()..load()),
                  ],
                  child: ProfileScreen(canManage: isOwner()),
                ),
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
        path: AppRoute.editRestaurant.path,
        name: AppRoute.editRestaurant.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.profile.path,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<EditRestaurantCubit>()..load(),
          child: const EditRestaurantScreen(),
        ),
      ),
      GoRoute(
        path: AppRoute.personalInformation.path,
        name: AppRoute.personalInformation.name,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<PersonalInfoCubit>()..load(),
          child: PersonalInformationScreen(isOwner: isOwner()),
        ),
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
        path: AppRoute.terms.path,
        name: AppRoute.terms.name,
        builder: (context, state) =>
            const LegalDocumentScreen(document: termsOfService),
      ),
      GoRoute(
        path: AppRoute.privacy.path,
        name: AppRoute.privacy.name,
        builder: (context, state) =>
            const LegalDocumentScreen(document: privacyPolicy),
      ),
      GoRoute(
        path: AppRoute.addExpense.path,
        name: AppRoute.addExpense.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.costs.path,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => sl<ExpenseFormCubit>()..loadCategories(),
            ),
            BlocProvider(create: (_) => sl<ImagePickerBloc>()),
          ],
          child: ExpenseFormScreen(expense: state.extra as Expense?),
        ),
      ),
      GoRoute(
        path: AppRoute.expenseDetails.path,
        name: AppRoute.expenseDetails.name,
        redirect: (_, state) =>
            state.extra is Expense ? null : AppRoute.costs.path,
        builder: (context, state) {
          final expense = state.extra as Expense;
          return BlocProvider(
            create: (_) => sl<ExpenseReceiptCubit>()..load(expense.receiptPath),
            child: ExpenseDetailsScreen(expense: expense, canManage: isOwner()),
          );
        },
      ),
      GoRoute(
        path: AppRoute.expenseCategories.path,
        name: AppRoute.expenseCategories.name,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<ExpenseCategoriesCubit>()..load(),
          child: ExpenseCategoriesScreen(canManage: isOwner()),
        ),
      ),
      GoRoute(
        path: AppRoute.addWastage.path,
        name: AppRoute.addWastage.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.costs.path,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<WastageFormCubit>(),
          child: WastageFormScreen(entry: state.extra as WastageEntry?),
        ),
      ),
      GoRoute(
        path: AppRoute.wastageDetails.path,
        name: AppRoute.wastageDetails.name,
        redirect: (_, state) =>
            state.extra is WastageEntry ? null : AppRoute.costs.path,
        builder: (context, state) => WastageDetailsScreen(
          entry: state.extra as WastageEntry,
          canManage: isOwner(),
        ),
      ),
      GoRoute(
        path: AppRoute.addMenuItem.path,
        name: AppRoute.addMenuItem.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.menu.path,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => sl<MenuItemFormCubit>()..loadCategories(),
            ),
            BlocProvider(create: (_) => sl<ImagePickerBloc>()),
          ],
          child: MenuItemFormScreen(item: state.extra as MenuItem?),
        ),
      ),
      GoRoute(
        path: AppRoute.menuItemDetails.path,
        name: AppRoute.menuItemDetails.name,
        redirect: (_, state) =>
            state.extra is MenuItemDetailsArgs ? null : AppRoute.menu.path,
        builder: (context, state) {
          final args = state.extra as MenuItemDetailsArgs;
          return BlocProvider(
            create: (_) => sl<MenuItemDetailsCubit>(param1: args)..load(),
            child: MenuItemDetailsScreen(
              periodLabel: args.periodLabel,
              canManage: isOwner(),
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoute.menuCategories.path,
        name: AppRoute.menuCategories.name,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<MenuCategoriesCubit>()..load(),
          child: MenuCategoriesScreen(canManage: isOwner()),
        ),
      ),
      GoRoute(
        path: AppRoute.addOrder.path,
        name: AppRoute.addOrder.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.sales.path,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<OrderEntryCubit>()..loadItems(),
          child: const OrderEntryScreen(),
        ),
      ),
      GoRoute(
        path: AppRoute.editOrder.path,
        name: AppRoute.editOrder.name,
        redirect: (_, state) =>
            isOwner() && state.extra is SalesOrder ? null : AppRoute.sales.path,
        builder: (context, state) {
          final order = state.extra as SalesOrder;
          return BlocProvider(
            create: (_) => sl<OrderEntryCubit>()..loadItems(editing: order),
            child: OrderEntryScreen(editing: order),
          );
        },
      ),
      GoRoute(
        path: AppRoute.batchEntry.path,
        name: AppRoute.batchEntry.name,
        redirect: (_, _) => isOwner() ? null : AppRoute.sales.path,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<OrderEntryCubit>()..loadItems(),
          child: const OrderEntryScreen(isBatchMode: true),
        ),
      ),
      GoRoute(
        path: AppRoute.orderDetails.path,
        name: AppRoute.orderDetails.name,
        redirect: (_, state) =>
            state.extra is SalesOrder ? null : AppRoute.sales.path,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<OrderDetailsCubit>(),
          child: OrderDetailsScreen(
            order: state.extra as SalesOrder,
            canManage: isOwner(),
          ),
        ),
      ),
    ],
  );
}

/// The restaurant's current date. Main-tab routes sit under
/// `RestaurantContextGate`, which has loaded it before they build.
DateTime _localDate(BuildContext context) =>
    context.read<RestaurantContextCubit>().state.localDate;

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
    if (input is MenuItemDetailsArgs) {
      return <String, Object?>{
        r'$type': 'menuItemDetails',
        'item': convert(input.item),
        'start': input.start.toIso8601String(),
        'end': input.end.toIso8601String(),
        'periodLabel': input.periodLabel,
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
        'signal': input.signal?.name,
        'notes': input.notes,
        'imagePath': input.imagePath,
        'imageUrl': input.imageUrl,
        'thumbUrl': input.thumbUrl,
      };
    }
    if (input is Expense) {
      return <String, Object?>{
        r'$type': 'expense',
        'id': input.id,
        'amount': input.amount,
        'description': input.description,
        'categoryId': input.categoryId,
        'categoryName': input.categoryName,
        'type': input.type.name,
        'expenseAt': input.expenseAt.toIso8601String(),
        'notes': input.notes,
        'receiptPath': input.receiptPath,
      };
    }
    if (input is WastageEntry) {
      return <String, Object?>{
        r'$type': 'wastageEntry',
        'id': input.id,
        'itemName': input.itemName,
        'loss': input.loss,
        'reason': input.reason.name,
        'date': input.date.toIso8601String(),
        'quantity': input.quantity,
        'unit': input.unit?.name,
        'notes': input.notes,
      };
    }
    if (input is SalesOrder) {
      return <String, Object?>{
        r'$type': 'salesOrder',
        'id': input.id,
        'orderNumber': input.orderNumber,
        'orderedAt': input.orderedAt.toIso8601String(),
        'channel': input.channel.name,
        'discount': input.discount,
        'notes': input.notes,
        'items': [
          for (final item in input.items)
            <String, Object?>{
              'id': item.id,
              'menuItemId': item.menuItemId,
              'name': item.name,
              'quantity': item.quantity,
              'unitPrice': item.unitPrice,
              'unitCost': item.unitCost,
            },
        ],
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
      'expense' => Expense(
        id: input['id'] as String,
        amount: input['amount'] as num,
        description: input['description'] as String,
        categoryId: input['categoryId'] as String,
        categoryName: input['categoryName'] as String,
        type: ExpenseType.values.byName(input['type'] as String),
        expenseAt: DateTime.parse(input['expenseAt'] as String),
        notes: input['notes'] as String?,
        receiptPath: input['receiptPath'] as String?,
      ),
      'wastageEntry' => WastageEntry(
        id: input['id'] as String,
        itemName: input['itemName'] as String,
        loss: input['loss'] as num,
        reason: WastageReason.values.byName(input['reason'] as String),
        date: DateTime.parse(input['date'] as String),
        quantity: input['quantity'] as num?,
        unit: switch (input['unit']) {
          final String unit => WastageUnit.values.byName(unit),
          _ => null,
        },
        notes: input['notes'] as String?,
      ),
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
        signal: input['signal'] == null
            ? null
            : MenuPerformanceSignal.values.byName(input['signal'] as String),
        notes: input['notes'] as String?,
        imagePath: input['imagePath'] as String?,
        imageUrl: input['imageUrl'] as String?,
        thumbUrl: input['thumbUrl'] as String?,
      ),
      'menuItemDetails' => MenuItemDetailsArgs(
        item: convert(input['item']) as MenuItem,
        start: DateTime.parse(input['start'] as String),
        end: DateTime.parse(input['end'] as String),
        periodLabel: input['periodLabel'] as String,
      ),
      'salesOrder' => SalesOrder(
        id: input['id'] as String,
        orderNumber: input['orderNumber'] as String,
        orderedAt: DateTime.parse(input['orderedAt'] as String),
        channel: OrderChannel.values.byName(input['channel'] as String),
        discount: input['discount'] as num,
        notes: input['notes'] as String?,
        items: [
          for (final item in (input['items'] as List).cast<Map>())
            SalesOrderItem(
              id: item['id'] as String,
              menuItemId: item['menuItemId'] as String,
              name: item['name'] as String,
              quantity: item['quantity'] as int,
              unitPrice: item['unitPrice'] as num,
              unitCost: item['unitCost'] as num,
            ),
        ],
      ),
      _ => input,
    };
  }
}
