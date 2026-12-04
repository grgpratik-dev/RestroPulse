import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the dependency direction between the top-level layers.
///
///   features/  ->  app/, core/
///   app/       ->  core/
///   core/      ->  (nothing inside the project above it)
///
/// These are cheap to state and easy to violate by adding one convenient
/// import, so they are asserted rather than left to review.
void main() {
  final importPattern = RegExp(
    r"""^\s*(?:import|export)\s+['"]package:restropulse/(src/[^'"]+)['"]""",
    multiLine: true,
  );

  Iterable<File> dartFilesIn(String dir) => Directory(dir)
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'));

  Map<String, List<String>> offendersIn(
    String dir,
    bool Function(String target) isForbidden,
  ) {
    final offenders = <String, List<String>>{};
    for (final file in dartFilesIn(dir)) {
      final bad = importPattern
          .allMatches(file.readAsStringSync())
          .map((m) => m.group(1)!)
          .where(isForbidden)
          .toList();
      if (bad.isNotEmpty) offenders[file.path] = bad;
    }
    return offenders;
  }

  test('core/ does not depend on app/ or features/', () {
    final offenders = offendersIn(
      'lib/src/core',
      (t) => t.startsWith('src/app/') || t.startsWith('src/features/'),
    );

    expect(
      offenders,
      isEmpty,
      reason:
          'core/ is the bottom layer. Move the shared piece down into '
          'core/, or move the importing file up into app/.\n$offenders',
    );
  });

  test('features do not import one another', () {
    final offenders = <String, List<String>>{};
    for (final file in dartFilesIn('lib/src/features')) {
      final owning = RegExp(r'lib/src/features/([^/]+)/').firstMatch(file.path);
      if (owning == null) continue;
      final self = owning.group(1);

      final bad = importPattern
          .allMatches(file.readAsStringSync())
          .map((m) => m.group(1)!)
          .where(
            (t) =>
                t.startsWith('src/features/') &&
                !t.startsWith('src/features/$self/'),
          )
          .toList();
      if (bad.isNotEmpty) offenders[file.path] = bad;
    }

    expect(
      offenders,
      isEmpty,
      reason:
          'Cross-feature imports couple features together. Promote the '
          'shared piece into core/ instead.\n$offenders',
    );
  });

  test('no barrel files — imports name the file they come from', () {
    final barrels = <String>[];
    for (final file in dartFilesIn('lib')) {
      final body = file
          .readAsLinesSync()
          .map((l) => l.trim())
          .where(
            (l) =>
                l.isNotEmpty &&
                !l.startsWith('//') &&
                // A `library;` directive does not stop a file being a barrel —
                // that is exactly how theme_constants.dart slipped through the
                // first sweep of this rule.
                !l.startsWith('library'),
          )
          .toList();
      if (body.isNotEmpty && body.every((l) => l.startsWith('export '))) {
        barrels.add(file.path);
      }
    }

    expect(
      barrels,
      isEmpty,
      reason:
          'Barrels hide the real dependency graph — they concealed five '
          'core/ -> app/ imports until they were removed. Import the defining '
          'file directly.\n$barrels',
    );
  });
}
