// ignore_for_file: avoid_print

import 'dart:io';

void main() {
  print('🏗️ Verifying project structure and import coupling...');
  final libDir = Directory('lib');
  if (!libDir.existsSync()) {
    print('✅ No lib directory found, skipping checks.');
    exit(0);
  }

  bool hasErrors = false;

  // Scan all dart files
  final dartFiles = libDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));

  for (final file in dartFiles) {
    final path = file.path;

    // 1. Enforce Feature Directory Structure
    if (path.contains('lib/features/')) {
      final segments = path.split('/');
      final featuresIndex = segments.indexOf('features');
      if (featuresIndex != -1 && segments.length > featuresIndex + 2) {
        final layer = segments[featuresIndex + 2];
        final allowedLayers = {'data', 'domain', 'presentation'};

        // Skip check if it is a top-level file directly inside the feature folder
        if (!layer.endsWith('.dart') && !allowedLayers.contains(layer)) {
          print('❌ Structure Violation in [${file.path}]:');
          print(
            '   Feature subdirectories must only be data, domain, or presentation. Found: "$layer"',
          );
          hasErrors = true;
        }
      }
    }

    // 2. Enforce Layer Import Coupling Rules
    final content = file.readAsLinesSync();
    for (int i = 0; i < content.length; i++) {
      final line = content[i];
      if (line.trim().startsWith('import ')) {
        // Enforce Domain Isolation: domain layer cannot import from data layer
        if (path.contains('/domain/') && line.contains('/data/')) {
          print('❌ Dependency Violation in [${file.path}:${i + 1}]:');
          print(
            '   Domain layer is decoupled and MUST NOT import from the data layer.',
          );
          print('   Violating line: "${line.trim()}"');
          hasErrors = true;
        }

        // Enforce Presentation Isolation: presentation layer cannot import raw data sources directly
        if (path.contains('/presentation/') &&
            line.contains('/data/sources/')) {
          print('❌ Dependency Violation in [${file.path}:${i + 1}]:');
          print(
            '   Presentation layer MUST NOT import raw data sources directly (use Repositories/use cases instead).',
          );
          print('   Violating line: "${line.trim()}"');
          hasErrors = true;
        }
      }
    }
  }

  if (hasErrors) {
    print(
      '❌ Architecture check failed! Please correct the structure/coupling violations before committing.',
    );
    exit(1);
  }

  print('✅ Architecture check passed! All layers are correctly decoupled.');
  exit(0);
}
