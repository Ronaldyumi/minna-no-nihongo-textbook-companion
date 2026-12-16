import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/home/presentation/home_page.dart';
import '../../features/kana/kana_page.dart';
import '../../l10n/app_localizations.dart';
import 'book_page.dart';
import 'edition_two_lesson.dart';

final companionRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (_, _) => const HomePage(companion: true),
      ),
      GoRoute(path: '/kana', name: 'kana', builder: (_, _) => const KanaPage()),
      GoRoute(
        path: '/books',
        name: 'books',
        builder: (_, _) => const BookPage(),
      ),
      for (final book in Textbook.values)
        GoRoute(
          path: book.path,
          builder: (_, _) => BookPage(book: book),
          routes: [
            for (final end in book.reviewEnds)
              GoRoute(
                path: 'review-$end',
                builder: (_, _) =>
                    EditionTwoReviewPage(end, bookPath: book.path),
              ),
            if (book.hasStageReview)
              GoRoute(
                path: 'stage-${book.last}',
                builder: (_, _) => EditionTwoReviewPage(
                  book.last,
                  bookPath: book.path,
                  stage: true,
                ),
              ),
            GoRoute(
              path: ':lesson',
              builder: (context, state) {
                final n = int.tryParse(state.pathParameters['lesson'] ?? '');
                return n != null && book.contains(n)
                    ? BookPage(
                        key: ValueKey((book.id, n)),
                        book: book,
                        lesson: n,
                      )
                    : const _MissingPage();
              },
            ),
          ],
        ),
    ],
    errorBuilder: (_, _) => const _MissingPage(),
  );
  ref.onDispose(router.dispose);
  return router;
});

class CompanionApp extends ConsumerWidget {
  const CompanionApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ThemeData theme(Brightness brightness) => ThemeData(
      fontFamily: 'MinnaPreviewSans',
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF27705A),
        brightness: brightness,
      ),
    );
    return MaterialApp.router(
      title: '《大家的日语》课堂伴学',
      locale: const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      routerConfig: ref.watch(companionRouterProvider),
    );
  }
}

class _MissingPage extends StatelessWidget {
  const _MissingPage();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('课号不在这本教材内')),
    body: Center(
      child: FilledButton(
        onPressed: () => context.go('/books'),
        child: const Text('返回教材目录'),
      ),
    ),
  );
}
