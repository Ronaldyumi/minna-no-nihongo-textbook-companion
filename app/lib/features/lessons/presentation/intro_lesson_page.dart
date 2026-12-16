import '../../../ancestor_navigation.dart';
import 'lesson_unit_cards.dart';
import '../application/lesson_units.dart';
import '../../dialogue/voice_menu.dart';
import '../../dialogue/speak_text.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../language.dart';
import '../../courses/application/catalog_provider.dart';
import '../application/intro_lesson.dart';

String lessonTitle(AppLocalizations text, String id, {String? fallback}) =>
    switch (lessonNumber(id)) {
      1 => text.introTitle,
      2 => text.lesson2Title,
      3 => text.lesson3Title,
      4 => text.lesson4Title,
      5 => text.lesson5Title,
      6 => text.lesson6Title,
      7 => text.lesson7Title,
      8 => text.lesson8Title,
      9 => text.lesson9Title,
      10 => text.lesson10Title,
      11 => text.lesson11Title,
      12 => text.lesson12Title,
      13 => text.lesson13Title,
      14 => text.lesson14Title,
      15 => text.lesson15Title,
      16 => text.lesson16Title,
      17 => text.lesson17Title,
      18 => text.lesson18Title,
      19 => text.lesson19Title,
      20 => text.lesson20Title,
      21 => text.lesson21Title,
      22 => text.lesson22Title,
      23 => text.lesson23Title,
      24 => text.lesson24Title,
      25 => text.lesson25Title,
      26 => text.lesson26Title,
      27 => text.lesson27Title,
      28 => text.lesson28Title,
      29 => text.lesson29Title,
      30 => text.lesson30Title,
      31 => text.lesson31Title,
      32 => text.lesson32Title,
      33 => text.lesson33Title,
      34 => text.lesson34Title,
      35 => text.lesson35Title,
      36 => text.lesson36Title,
      37 => text.lesson37Title,
      38 => text.lesson38Title,
      39 => text.lesson39Title,
      40 => text.lesson40Title,
      41 => text.lesson41Title,
      42 => text.lesson42Title,
      43 => text.lesson43Title,
      44 => text.lesson44Title,
      45 => text.lesson45Title,
      46 => text.lesson46Title,
      47 => text.lesson47Title,
      48 => text.lesson48Title,
      49 => text.lesson49Title,
      50 => text.lesson50Title,
      51 => text.lesson51Title,
      52 => text.lesson52Title,
      53 => text.lesson53Title,
      54 => text.lesson54Title,
      55 => text.lesson55Title,
      56 => text.lesson56Title,
      57 => text.lesson57Title,
      58 => text.lesson58Title,
      59 => text.lesson59Title,
      60 => text.lesson60Title,
      61 => text.lesson61Title,
      62 => text.lesson62Title,
      63 => text.lesson63Title,
      64 => text.lesson64Title,
      65 => text.lesson65Title,
      66 => text.lesson66Title,
      67 => text.lesson67Title,
      68 => text.lesson68Title,
      69 => text.lesson69Title,
      70 => text.lesson70Title,
      71 => text.lesson71Title,
      72 => text.lesson72Title,
      73 => text.lesson73Title,
      74 => text.lesson74Title,
      75 => text.lesson75Title,
      76 => text.lesson76Title,
      77 => text.lesson77Title,
      78 => text.lesson78Title,
      79 => text.lesson79Title,
      80 => text.lesson80Title,
      81 => text.lesson81Title,
      82 => text.lesson82Title,
      83 => text.lesson83Title,
      84 => text.lesson84Title,
      85 => text.lesson85Title,
      86 => text.lesson86Title,
      87 => text.lesson87Title,
      88 => text.lesson88Title,
      89 => text.lesson89Title,
      90 => text.lesson90Title,
      91 => text.lesson91Title,
      92 => text.lesson92Title,
      93 => text.lesson93Title,
      94 => text.lesson94Title,
      95 => text.lesson95Title,
      96 => text.lesson96Title,
      97 => text.lesson97Title,
      98 => text.lesson98Title,
      99 => text.lesson99Title,
      100 => text.lesson100Title,
      _ => fallback ?? id,
    };

class IntroLessonPage extends ConsumerStatefulWidget {
  const IntroLessonPage({super.key, required this.lessonId});

  final String lessonId;

  @override
  ConsumerState<IntroLessonPage> createState() => _IntroLessonPageState();
}

class _IntroLessonPageState extends ConsumerState<IntroLessonPage> {
  final _selected = List<int?>.filled(3, null);
  List<bool>? _result;
  bool _saving = false;
  bool _saved = false;
  bool _saveFailed = false;
  bool _wrongSaved = false;

  Future<void> _check(IntroLesson lesson) async {
    if (_saving || _saved || _selected.any((value) => value == null)) return;
    final result = lesson.grade(_selected);
    final allCorrect = result.every((correct) => correct);
    setState(() {
      _result = result;
      _saveFailed = false;
      _saving = true;
      _wrongSaved = false;
    });
    final id = widget.lessonId;
    try {
      await withStudyDatabase(
        (db) => db.saveExercise(id, result, DateTime.now().toUtc()),
      );
      if (!mounted) return;
      setState(() {
        _saved = allCorrect;
        _wrongSaved = !allCorrect;
        _saving = false;
      });
      ref.invalidate(catalogProvider);
      ref.invalidate(studyCompletionProvider(id));
      ref.invalidate(dueReviewsProvider);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saveFailed = true;
        _saving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final traditional = Localizations.localeOf(context).scriptCode == 'Hant';
    String localized(LocalText text) => traditional ? text.hant : text.hans;
    final id = widget.lessonId;
    final lesson = ref.watch(bundledLessonProvider(id));
    final completed = ref.watch(studyCompletionProvider(id));
    final units = ref.watch(lessonUnitsProvider);
    final aim = switch (lessonNumber(id)) {
      2 => strings.lesson2Aim,
      3 => strings.lesson3Aim,
      4 => strings.lesson4Aim,
      5 => strings.lesson5Aim,
      6 => strings.lesson6Aim,
      7 => strings.lesson7Aim,
      8 => strings.lesson8Aim,
      9 => strings.lesson9Aim,
      10 => strings.lesson10Aim,
      11 => strings.lesson11Aim,
      12 => strings.lesson12Aim,
      13 => strings.lesson13Aim,
      14 => strings.lesson14Aim,
      15 => strings.lesson15Aim,
      16 => strings.lesson16Aim,
      17 => strings.lesson17Aim,
      18 => strings.lesson18Aim,
      19 => strings.lesson19Aim,
      20 => strings.lesson20Aim,
      21 => strings.lesson21Aim,
      22 => strings.lesson22Aim,
      23 => strings.lesson23Aim,
      24 => strings.lesson24Aim,
      25 => strings.lesson25Aim,
      26 => strings.lesson26Aim,
      27 => strings.lesson27Aim,
      28 => strings.lesson28Aim,
      29 => strings.lesson29Aim,
      30 => strings.lesson30Aim,
      31 => strings.lesson31Aim,
      32 => strings.lesson32Aim,
      33 => strings.lesson33Aim,
      34 => strings.lesson34Aim,
      35 => strings.lesson35Aim,
      36 => strings.lesson36Aim,
      37 => strings.lesson37Aim,
      38 => strings.lesson38Aim,
      39 => strings.lesson39Aim,
      40 => strings.lesson40Aim,
      41 => strings.lesson41Aim,
      42 => strings.lesson42Aim,
      43 => strings.lesson43Aim,
      44 => strings.lesson44Aim,
      45 => strings.lesson45Aim,
      46 => strings.lesson46Aim,
      47 => strings.lesson47Aim,
      48 => strings.lesson48Aim,
      49 => strings.lesson49Aim,
      50 => strings.lesson50Aim,
      51 => strings.lesson51Aim,
      52 => strings.lesson52Aim,
      53 => strings.lesson53Aim,
      54 => strings.lesson54Aim,
      55 => strings.lesson55Aim,
      56 => strings.lesson56Aim,
      57 => strings.lesson57Aim,
      58 => strings.lesson58Aim,
      59 => strings.lesson59Aim,
      60 => strings.lesson60Aim,
      61 => strings.lesson61Aim,
      62 => strings.lesson62Aim,
      63 => strings.lesson63Aim,
      64 => strings.lesson64Aim,
      65 => strings.lesson65Aim,
      66 => strings.lesson66Aim,
      67 => strings.lesson67Aim,
      68 => strings.lesson68Aim,
      69 => strings.lesson69Aim,
      70 => strings.lesson70Aim,
      71 => strings.lesson71Aim,
      72 => strings.lesson72Aim,
      73 => strings.lesson73Aim,
      74 => strings.lesson74Aim,
      75 => strings.lesson75Aim,
      76 => strings.lesson76Aim,
      77 => strings.lesson77Aim,
      78 => strings.lesson78Aim,
      79 => strings.lesson79Aim,
      80 => strings.lesson80Aim,
      81 => strings.lesson81Aim,
      82 => strings.lesson82Aim,
      83 => strings.lesson83Aim,
      84 => strings.lesson84Aim,
      85 => strings.lesson85Aim,
      86 => strings.lesson86Aim,
      87 => strings.lesson87Aim,
      88 => strings.lesson88Aim,
      89 => strings.lesson89Aim,
      90 => strings.lesson90Aim,
      91 => strings.lesson91Aim,
      92 => strings.lesson92Aim,
      93 => strings.lesson93Aim,
      94 => strings.lesson94Aim,
      95 => strings.lesson95Aim,
      96 => strings.lesson96Aim,
      97 => strings.lesson97Aim,
      98 => strings.lesson98Aim,
      99 => strings.lesson99Aim,
      100 => strings.lesson100Aim,
      _ => strings.introAim,
    };
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(inCourses: true),
        title: Text(lessonTitle(strings, id)),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _LessonSequenceNavigation(
                  key: const ValueKey('lesson-nav-top'),
                  lessonId: id,
                  enabled: !_saving,
                ),
                ...lesson.when<List<Widget>>(
                  loading: () => [Text(strings.catalogLoading)],
                  error: (_, _) => [Text(strings.catalogReadError)],
                  data: (content) => [
                    Text(aim, style: theme.titleLarge),
                    const SizedBox(height: 12),
                    if (!_saved && completed.value == true)
                      Semantics(
                        liveRegion: true,
                        child: Text(strings.introSaved),
                      ),
                    Text(strings.lessonText, style: theme.titleLarge),
                    for (final example in content.examples)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SpeakText(
                                example.ja,
                                style: theme.titleMedium,
                                accessibilityLabel:
                                    '${strings.lessonReadAloud}：${example.ja}',
                              ),
                              Text(example.reading),
                              const SizedBox(height: 6),
                              Text(localized(example.meaning)),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 12),
                    ...units.when(
                      loading: () => [const LinearProgressIndicator()],
                      error: (_, _) => [
                        Text(strings.catalogReadError),
                        TextButton(
                          onPressed: () => ref.invalidate(lessonUnitsProvider),
                          child: Text(strings.catalogRetry),
                        ),
                      ],
                      data: (catalog) => [
                        LessonUnitCards(lessonId: id, unit: catalog[id]!),
                      ],
                    ),
                    Card(
                      child: ExpansionTile(
                        key: PageStorageKey('lesson-exercise-$id'),
                        maintainState: true,
                        leading: const Icon(Icons.edit_note),
                        title: Text(strings.introExercise),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          16,
                        ),
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(strings.introDirections),
                          for (final (index, question)
                              in content.questions.indexed) ...[
                            const SizedBox(height: 16),
                            Text(
                              '${index + 1}. ${localized(question.prompt)}',
                              style: theme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            for (final (choice, label)
                                in question.choices.indexed)
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Semantics(
                                  selected: _selected[index] == choice,
                                  child: OutlinedButton.icon(
                                    icon: Icon(
                                      _selected[index] == choice
                                          ? Icons.radio_button_checked
                                          : Icons.radio_button_unchecked,
                                    ),
                                    label: Text(label),
                                    onPressed: _saving || _saved
                                        ? null
                                        : () => setState(() {
                                            _selected[index] = choice;
                                            _result = null;
                                            _saveFailed = false;
                                            _wrongSaved = false;
                                          }),
                                  ),
                                ),
                              ),
                            if (_result case final result?)
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  '${result[index] ? strings.introCorrect : strings.introTryAgain} ${localized(question.explanation)}',
                                ),
                              ),
                          ],
                          const SizedBox(height: 20),
                          if (completed.hasError && !_saved) ...[
                            Text(
                              completed.error is UnsupportedError
                                  ? strings.catalogStorageUnavailable
                                  : strings.catalogReadError,
                            ),
                            TextButton(
                              onPressed: () =>
                                  ref.invalidate(studyCompletionProvider(id)),
                              child: Text(strings.catalogRetry),
                            ),
                          ],
                          FilledButton(
                            onPressed:
                                completed.hasValue &&
                                    !completed.hasError &&
                                    !completed.isLoading &&
                                    !_saving &&
                                    !_saved &&
                                    _selected.every((value) => value != null)
                                ? () => _check(content)
                                : null,
                            child: Text(
                              _saving
                                  ? strings.introSaving
                                  : strings.introCheck,
                            ),
                          ),
                          if (_saveFailed)
                            Semantics(
                              liveRegion: true,
                              child: Text(strings.introSaveFailed),
                            ),
                          if (_saved) ...[
                            Semantics(
                              liveRegion: true,
                              child: Text(strings.introSaved),
                            ),
                            TextButton(
                              onPressed: () => setState(() {
                                _selected.fillRange(0, _selected.length, null);
                                _result = null;
                                _saved = false;
                                _wrongSaved = false;
                              }),
                              child: Text(strings.reviewAgain),
                            ),
                          ],
                          if (_wrongSaved)
                            Semantics(
                              liveRegion: true,
                              child: Text(strings.reviewAdded),
                            ),
                          if (_saved || _wrongSaved)
                            TextButton(
                              onPressed: () => context.pushNamed('review'),
                              child: Text(strings.reviewTitle),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LessonSequenceNavigation extends StatelessWidget {
  const _LessonSequenceNavigation({
    required this.lessonId,
    required this.enabled,
    super.key,
  });

  final String lessonId;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final position = lessonNumber(lessonId);
    if (position == 0) return const SizedBox.shrink();

    final strings = AppLocalizations.of(context)!;
    final previous = position > 1 ? bundledLessons[position - 2].id : null;
    final next = position < bundledLessons.length
        ? bundledLessons[position].id
        : null;
    VoidCallback? goTo(String id) =>
        enabled ? () => context.go('/courses/$id') : null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          if (previous case final id?)
            OutlinedButton.icon(
              onPressed: goTo(id),
              icon: const Icon(Icons.chevron_left),
              label: Text(strings.lessonPrevious),
            ),
          if (next case final id?)
            OutlinedButton.icon(
              onPressed: goTo(id),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.chevron_right),
              label: Text(strings.lessonNext),
            ),
        ],
      ),
    );
  }
}
