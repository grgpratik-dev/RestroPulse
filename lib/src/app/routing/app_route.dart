/// Routes available in the application.
///
/// The enum value's [name] is used as the GoRouter route name, while [path]
/// defines its URL location.
enum AppRoute {
  onboarding('/onboarding'),
  splash('/splash'),
  auth('/auth'),
  verifyOTP('/verify-otp'),
  restaurantAccess('/restaurant-access'),
  chooseCountry('/choose-country'),
  createRestaurant('/restaurant/create'),
  joinRestaurant('/restaurant/join'),
  main('/main'),
  profile('/profile'),
  editRestaurant('/profile/restaurant/edit'),
  personalInformation('/profile/personal-information'),
  membersAccess('/profile/members-access'),
  helpSupport('/help-support'),
  terms('/terms'),
  privacy('/privacy'),
  costs('/costs'),
  addExpense('/costs/expense/add'),
  expenseDetails('/costs/expense/details'),
  expenseCategories('/costs/expense-categories'),
  addWastage('/costs/wastage/add'),
  wastageDetails('/costs/wastage/details'),
  menu('/menu'),
  addMenuItem('/menu/item/add'),
  menuItemDetails('/menu/item/details'),
  menuCategories('/menu/categories'),
  insights('/insights'),
  sales('/sales'),
  addOrder('/sales/order/add'),
  editOrder('/sales/order/edit'),
  batchEntry('/sales/batch'),
  orderDetails('/sales/order/details');

  const AppRoute(this.path);

  final String path;
}
