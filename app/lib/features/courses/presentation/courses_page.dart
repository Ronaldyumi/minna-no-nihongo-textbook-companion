import '../../../ancestor_navigation.dart';
import '../../lessons/application/lesson_units.dart';
import '../../lessons/presentation/chapter_review_page.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/catalog/catalog_database.dart';
import '../../../l10n/app_localizations.dart';
import '../../../language.dart';
import '../../lessons/application/intro_lesson.dart';
import '../../lessons/presentation/intro_lesson_page.dart' show lessonTitle;
import '../application/catalog_provider.dart';

class CoursesPage extends ConsumerWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = AppLocalizations.of(context)!;
    final catalog = ref.watch(catalogProvider);
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(text.coursesTitle),
        actions: [
          TextButton(
            onPressed: () => context.pushNamed('review'),
            child: Text(text.reviewTitle),
          ),
          const LanguageMenu(),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: catalog.when(
                skipLoadingOnRefresh: false,
                loading: () => [
                  const LinearProgressIndicator(),
                  const SizedBox(height: 12),
                  Text(text.catalogLoading),
                ],
                error: (error, _) => [
                  Text(
                    error is UnsupportedError
                        ? text.catalogStorageUnavailable
                        : text.catalogReadError,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: OutlinedButton(
                      onPressed: () => ref.invalidate(catalogProvider),
                      child: Text(text.catalogRetry),
                    ),
                  ),
                ],
                data: (entries) => entries.isEmpty
                    ? [Text(text.catalogEmpty)]
                    : _buildEntries(context, entries, text),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildEntries(
    BuildContext context,
    List<CatalogEntry> entries,
    AppLocalizations text,
  ) {
    final theme = Theme.of(context).textTheme;
    final items = <Widget>[];
    String? previousCourse;
    String? previousLevel;
    for (final entry in entries) {
      if (entry.courseId != previousCourse) {
        items.add(
          Padding(
            padding: const EdgeInsets.only(top: 18, bottom: 8),
            child: Text(
              entry.courseId == introCourseId
                  ? text.introCourse
                  : entry.courseTitle,
              style: theme.titleLarge,
            ),
          ),
        );
        previousCourse = entry.courseId;
        previousLevel = null;
      }
      if (entry.levelId != null && entry.levelId != previousLevel) {
        items.add(
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 4),
            child: Text(
              entry.levelId == introLevelId
                  ? text.introLevel
                  : entry.levelTitle!,
              style: theme.titleMedium,
            ),
          ),
        );
        previousLevel = entry.levelId;
      }
      if (entry.lessonTitle case final title?) {
        items.add(
          Card(
            child: ListTile(
              title: Text(lessonTitle(text, entry.lessonId!, fallback: title)),
              onTap: lessonNumber(entry.lessonId!) > 0
                  ? () => context.go('/courses/${entry.lessonId}')
                  : null,
              subtitle: Text(
                entry.completed
                    ? text.catalogCompleted
                    : text.catalogNotCompleted,
              ),
              leading: Icon(
                entry.completed ? Icons.check_circle_outline : Icons.menu_book,
              ),
            ),
          ),
        );
        final number = lessonNumber(entry.lessonId!);
        if (entry.courseId == introCourseId &&
            chapterLessonIds(number).isNotEmpty) {
          items.add(
            Card(
              child: ListTile(
                leading: const Icon(Icons.fact_check_outlined),
                title: Text(chapterTitle(text, number)),
                subtitle: Text(text.chapterBlurb),
                onTap: () => context.go('/courses/chapter-review/$number'),
              ),
            ),
          );
        }
        if (entry.courseId == introCourseId &&
            chapterLessonIds(number, stage: true).isNotEmpty) {
          items.add(
            Card(
              child: ListTile(
                leading: const Icon(Icons.checklist_rtl),
                title: Text(stageTitle(text, number)),
                subtitle: Text(text.stageBlurb),
                onTap: () => context.go('/courses/stage-review/$number'),
              ),
            ),
          );
        }
      }
    }
    return items;
  }
}
