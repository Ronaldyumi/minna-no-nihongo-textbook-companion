import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/catalog/catalog_database.dart';
import '../../../data/catalog/open_catalog_native.dart'
    if (dart.library.js_interop) '../../../data/catalog/open_catalog_web.dart';

import '../../lessons/application/intro_lesson.dart';

final catalogProvider = FutureProvider.autoDispose<List<CatalogEntry>>((
  ref,
) async {
  for (final lesson in bundledLessons) {
    await ref.watch(bundledLessonProvider(lesson.id).future);
  }
  final database = await openCatalog();
  try {
    await installBundledLessons(database);
    return await database.readCatalog();
  } finally {
    await database.close();
  }
});
