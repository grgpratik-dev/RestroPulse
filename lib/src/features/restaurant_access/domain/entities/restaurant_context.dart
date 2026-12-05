/// Where the signed-in user's restaurant stands right now, on its own clock.
///
/// [localDate] is the restaurant's current calendar date in its timezone.
/// Every "today / this week / this month" in the app starts from it, never
/// from the phone's clock (spec §11).
final class RestaurantContext {
  const RestaurantContext({
    required this.restaurantId,
    required this.restaurantName,
    this.logoPath,
    required this.localDate,
    required this.currencyCode,
    required this.timezone,
  });

  final String restaurantId;
  final String restaurantName;

  /// Storage path of the logo, if one was uploaded.
  final String? logoPath;

  /// Date only (no time part).
  final DateTime localDate;
  final String currencyCode;
  final String timezone;

  /// Up to two initials for the avatar ("Sim Caf" → "SC").
  String get initials {
    final words = restaurantName
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    final letters = words.length == 1
        ? words.first.substring(0, words.first.length.clamp(0, 2))
        : '${words[0][0]}${words[1][0]}';
    return letters.toUpperCase();
  }
}
