/// Spacing tokens on a 4-pt grid. Layout rules (card inset 16, header and
/// section-title inset 20, section gap 16) are in DESIGN.md.
abstract final class AppSpacing {
  static const double space2xs = 4;
  static const double spaceXs = 8;
  static const double spaceSm = 12;
  static const double spaceMd = 16;

  /// Headers and section titles from the screen edge, so their text lines up
  /// with the content of cards inset by [spaceMd].
  static const double spaceMdLg = 20;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double space2xl = 40;
  static const double space3xl = 48;
  static const double space4xl = 64;
  static const double space5xl = 80;
  static const double space6xl = 96;
}
