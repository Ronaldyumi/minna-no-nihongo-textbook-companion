import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../language.dart';
import '../../lessons/application/intro_lesson.dart' show bundledLessons;

typedef _Entry = (String, IconData, String, String);

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.companion = false});
  final bool companion;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      backgroundColor: colors.surfaceContainerLow,
      appBar: AppBar(
        title: Text(
          companion ? "教材配套版" : t.appTitle,
          overflow: TextOverflow.ellipsis,
        ),
        actions: companion ? null : const [LanguageMenu()],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final side = constraints.maxWidth >= 700 ? 32.0 : 16.0;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1056),
                child: ListView(
                  padding: EdgeInsets.fromLTRB(side, 16, side, 36),
                  children: [
                    _CourseHero(
                      t: t,
                      desktop: constraints.maxWidth >= 850,
                      companion: companion,
                    ),
                    if (companion) ...[
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FilledButton.tonalIcon(
                          onPressed: () => context.go('/books/e2-i/1'),
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('直接打开第 1 课'),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const _EntryGroup(
                        title: "专项练习",
                        description: "五十音是独立基础练习，不属于教材原文。",
                        entries: [
                          (
                            "kana",
                            Icons.grid_view_rounded,
                            "五十音",
                            "平假名、片假名、离线点读和基础测验。",
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text("独立配套工具，非出版社官方产品。请使用老师指定的纸质或正版电子教材。"),
                    ],
                    if (!companion) ...[
                      const SizedBox(height: 32),
                      _EntryGroup(
                        title: t.homePracticeHeading,
                        description: t.homePracticeDescription,
                        entries: [
                          (
                            'kana',
                            Icons.grid_view_rounded,
                            t.kanaTitle,
                            t.homeKanaDetail,
                          ),
                          (
                            'dialogue',
                            Icons.headphones_rounded,
                            t.homeDialogueTitle,
                            t.homeDialogueDetail,
                          ),
                          (
                            'reading',
                            Icons.auto_stories_outlined,
                            t.homeReadingTitle,
                            t.homeReadingDetail,
                          ),
                          (
                            'reference',
                            Icons.menu_book_rounded,
                            t.homeReferenceTitle,
                            t.homeReferenceDetail,
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      _EntryGroup(
                        title: t.homeToolsHeading,
                        entries: [
                          (
                            'review',
                            Icons.event_repeat_rounded,
                            t.reviewTitle,
                            t.homeReviewDetail,
                          ),
                          (
                            'backup',
                            Icons.save_alt_rounded,
                            t.backupTitle,
                            t.homeBackupDetail,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lock_outline_rounded,
                            size: 16,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              t.studyOffline,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CourseHero extends StatelessWidget {
  const _CourseHero({
    required this.t,
    required this.desktop,
    required this.companion,
  });
  final bool companion;
  final AppLocalizations t;
  final bool desktop;

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    const light = Color(0xFFF4FBF5);
    const muted = Color(0xFFC8E7DC);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF102B3A), Color(0xFF175544)],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned(
              right: -48,
              top: -70,
              child: ExcludeSemantics(
                child: IgnorePointer(
                  child: Container(
                    width: desktop ? 330 : 200,
                    height: desktop ? 330 : 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0x22E9FCF4),
                        width: 25,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(desktop ? 38 : 22),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: const Color(0x20E9FCF4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            child: Text(
                              companion
                                  ? "独立配套 · 本地预览"
                                  : t.homeLessonCount(bundledLessons.length),
                              style: type.labelLarge?.copyWith(color: muted),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Semantics(
                          container: true,
                          headingLevel: 1,
                          child: Text(
                            companion ? "《大家的日语》课堂伴学" : t.homeHeadline,
                            style:
                                (desktop
                                        ? type.displaySmall
                                        : type.headlineSmall)
                                    ?.copyWith(
                                      color: light,
                                      fontWeight: FontWeight.bold,
                                    ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 540),
                          child: Text(
                            companion
                                ? "跟着老师用书学习。先选和手中一致的版次与册别，再按课号打开配套页。"
                                : t.homeIntro,
                            style: type.bodyMedium?.copyWith(
                              color: muted,
                              height: 1.55,
                            ),
                          ),
                        ),
                        const SizedBox(height: 21),
                        FilledButton.icon(
                          onPressed: () =>
                              context.goNamed(companion ? 'books' : 'courses'),
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: Text(companion ? "选择教材" : t.browseCourses),
                          style: FilledButton.styleFrom(
                            backgroundColor: light,
                            foregroundColor: const Color(0xFF12382E),
                            minimumSize: const Size(0, 46),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (desktop) ...[
                    const SizedBox(width: 32),
                    ExcludeSemantics(
                      child: Container(
                        width: 142,
                        height: 142,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0x26C9F1E3),
                          borderRadius: BorderRadius.circular(36),
                          border: Border.all(color: const Color(0x55C9F1E3)),
                        ),
                        child: Text(
                          'あ',
                          style: type.displayLarge?.copyWith(
                            color: light,
                            fontSize: 78,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryGroup extends StatelessWidget {
  const _EntryGroup({
    required this.title,
    this.description,
    required this.entries,
  });
  final String title;
  final String? description;
  final List<_Entry> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          container: true,
          headingLevel: 2,
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 6),
          Text(
            description!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, bounds) {
            const gap = 12.0;
            final width = bounds.maxWidth >= 615
                ? (bounds.maxWidth - gap) / 2
                : bounds.maxWidth;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final entry in entries)
                  SizedBox(
                    width: width,
                    child: _EntryCard(entry: entry),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard({required this.entry});
  final _Entry entry;

  @override
  Widget build(BuildContext context) {
    final (route, icon, title, detail) = entry;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: colors.surface,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: () => context.goNamed(route),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: colors.onPrimaryContainer, size: 23),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        detail,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
