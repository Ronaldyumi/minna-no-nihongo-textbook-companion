import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'ancestor_navigation.dart';
import 'features/courses/presentation/courses_page.dart';
import 'features/home/presentation/home_page.dart';
import 'features/reading/reading_page.dart';
import 'features/backup/backup_page.dart';
import 'features/dialogue/dialogue_page.dart';
import 'features/kana/kana_page.dart';
import 'features/reference/reference_page.dart';
import 'features/lessons/application/intro_lesson.dart';
import 'features/lessons/presentation/intro_lesson_page.dart';
import 'features/lessons/presentation/review_page.dart';
import 'features/lessons/presentation/chapter_review_page.dart';
import 'l10n/app_localizations.dart';
import 'language.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
        routes: [
          GoRoute(
            path: 'reading',
            name: 'reading',
            builder: (context, state) => const ReadingPage(),
          ),
          GoRoute(
            path: 'backup',
            name: 'backup',
            builder: (context, state) => const BackupPage(),
          ),
          GoRoute(
            path: 'dialogue',
            name: 'dialogue',
            builder: (context, state) => DialoguePage(
              initialScene:
                  int.tryParse(state.uri.queryParameters['scene'] ?? '') ?? 1,
            ),
          ),
          GoRoute(
            path: 'kana',
            name: 'kana',
            builder: (context, state) => const KanaPage(),
          ),
          GoRoute(
            path: 'reference',
            name: 'reference',
            builder: (context, state) => const ReferencePage(),
          ),
          GoRoute(
            path: 'review',
            name: 'review',
            builder: (context, state) => const ReviewPage(),
          ),
          GoRoute(
            path: 'courses',
            name: 'courses',
            builder: (context, state) => const CoursesPage(),
            routes: [
              GoRoute(
                path: 'chapter-review/:end',
                builder: (context, state) {
                  final end =
                      int.tryParse(state.pathParameters['end'] ?? '') ?? 0;
                  return ChapterReviewPage(key: ValueKey(end), end: end);
                },
              ),
              GoRoute(
                path: 'stage-review/:end',
                builder: (context, state) {
                  final end =
                      int.tryParse(state.pathParameters['end'] ?? '') ?? 0;
                  return ChapterReviewPage(
                    key: ValueKey(end),
                    end: end,
                    stage: true,
                  );
                },
              ),
              for (final lesson in bundledLessons)
                GoRoute(
                  path: lesson.id,
                  name: lesson.id == introLessonId ? 'introLesson' : lesson.id,
                  builder: (context, state) => IntroLessonPage(
                    key: ValueKey(lesson.id),
                    lessonId: lesson.id,
                  ),
                  routes: [
                    GoRoute(
                      path: 'dialogue',
                      builder: (context, state) => DialoguePage(
                        lessonId: lesson.id,
                        initialScene:
                            int.tryParse(
                              state.uri.queryParameters['scene'] ?? '',
                            ) ??
                            1,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) {
      final text = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: AppBar(
          title: Text(text.appTitle),
          bottom: const AncestorNavigation(),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Text(text.notFound)],
          ),
        ),
      );
    },
  );
  ref.onDispose(router.dispose);
  return router;
});

class LearningApp extends ConsumerWidget {
  const LearningApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const seed = Color(0xFF27705A);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      locale: ref.watch(languageProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) => resolveLanguage(locales),
      theme: ThemeData(
        fontFamily: 'MinnaPreviewSans',
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
      ),
      darkTheme: ThemeData(
        fontFamily: 'MinnaPreviewSans',
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
