/// A legal text, as data: the screen that shows it knows nothing about what
/// it says, so the wording can be revised (or sent for review) without
/// touching any layout. Same shape as the saas app's.
class LegalDocument {
  const LegalDocument({
    required this.title,
    required this.lastUpdated,
    required this.intro,
    required this.sections,
  });

  final String title;

  /// Shown under the title, e.g. `5 December 2026`.
  final String lastUpdated;

  /// The paragraph before the first section.
  final String intro;
  final List<LegalSection> sections;
}

/// One heading with what sits under it: paragraphs first, then a bullet list
/// when there is one.
class LegalSection {
  const LegalSection({
    required this.heading,
    this.paragraphs = const [],
    this.bullets = const [],
  });

  final String heading;
  final List<String> paragraphs;
  final List<String> bullets;
}
