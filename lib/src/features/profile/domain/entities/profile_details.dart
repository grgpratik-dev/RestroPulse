/// The part of the app a problem report is about.
enum SupportArea {
  sales('Sales'),
  costs('Costs'),
  menu('Menu'),
  insights('Insights'),
  account('Account'),
  other('Something else');

  const SupportArea(this.label);

  final String label;
}

/// The restaurant as the owner edits it on Profile.
final class RestaurantDetails {
  const RestaurantDetails({
    required this.id,
    required this.name,
    this.phone,
    this.address,
    this.logoUrl,
    this.logoThumbUrl,
  });

  final String id;
  final String name;
  final String? phone;
  final String? address;

  /// A short-lived link to the private logo, or null without one.
  final String? logoUrl;

  /// The small logo for badges; same link as [logoUrl] for logos saved
  /// before thumbnails.
  final String? logoThumbUrl;
}

/// The signed-in person.
final class AccountProfile {
  const AccountProfile({
    required this.email,
    this.fullName,
    this.phone,
    this.avatarUrl,
  });

  final String? email;
  final String? fullName;
  final String? phone;

  /// A short-lived link to the private avatar, or null without one.
  final String? avatarUrl;
}
