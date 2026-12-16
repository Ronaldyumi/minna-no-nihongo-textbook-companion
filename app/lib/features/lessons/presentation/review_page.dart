import '../../../ancestor_navigation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/catalog/catalog_database.dart';
import '../../../l10n/app_localizations.dart';
import '../../../language.dart';
import '../application/intro_lesson.dart';
import 'intro_lesson_page.dart' show lessonTitle;

class ReviewPage extends ConsumerWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    final queue = ref.watch(dueReviewsProvider);
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(strings.reviewTitle),
        actions: const [LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: queue.when(
                loading: () => [
                  const LinearProgressIndicator(),
                  Text(strings.catalogLoading),
                ],
                error: (error, _) => [
                  Text(
                    error is UnsupportedError
                        ? strings.catalogStorageUnavailable
                        : strings.catalogReadError,
                  ),
                  TextButton(
                    onPressed: () => ref.invalidate(dueReviewsProvider),
                    child: Text(strings.catalogRetry),
                  ),
                ],
                data: (items) => [
                  Text(
                    '${strings.reviewDue}：${items.length}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  if (items.isEmpty)
                    Text(strings.reviewEmpty)
                  else
                    _QuestionCard(
                      key: ValueKey((
                        items.first.lessonId,
                        items.first.questionIndex,
                        items.first.stage,
                        items.first.dueAtUtcMs,
                      )),
                      item: items.first,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuestionCard extends ConsumerStatefulWidget {
  const _QuestionCard({super.key, required this.item});
  final ReviewItem item;
  @override
  ConsumerState<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends ConsumerState<_QuestionCard> {
  int? _selected;
  bool _saving = false;
  bool? _correct;
  bool _failed = false;

  Future<void> _save(IntroQuestion question) async {
    final correct = _selected == question.answer;
    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await withStudyDatabase(
        (db) => db.answerReview(widget.item, correct, DateTime.now().toUtc()),
      );
      if (mounted) setState(() => _correct = correct);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.item.lessonId;
    final strings = AppLocalizations.of(context)!;
    final traditional = Localizations.localeOf(context).scriptCode == 'Hant';
    String local(LocalText text) => traditional ? text.hant : text.hans;
    final content = ref.watch(bundledLessonProvider(id));
    return content.when(
      loading: () => const LinearProgressIndicator(),
      error: (_, _) => Text(strings.catalogReadError),
      data: (lesson) {
        if (widget.item.questionIndex >= lesson.questions.length) {
          return Text(strings.catalogReadError);
        }
        final question = lesson.questions[widget.item.questionIndex];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lessonTitle(strings, id)),
            const SizedBox(height: 12),
            Text(
              local(question.prompt),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            for (final (index, choice) in question.choices.indexed)
              Semantics(
                selected: _selected == index,
                child: OutlinedButton.icon(
                  onPressed: _saving || _correct != null
                      ? null
                      : () => setState(() {
                          _selected = index;
                          _failed = false;
                        }),
                  icon: Icon(
                    _selected == index
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                  ),
                  label: Text(choice),
                ),
              ),
            const SizedBox(height: 12),
            if (_correct case final correct?) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  '${correct ? strings.introCorrect : strings.introTryAgain} ${local(question.explanation)}',
                ),
              ),
              if (!correct) Text(strings.reviewRetryLater),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _selected = null;
                    _correct = null;
                  });
                  ref.invalidate(dueReviewsProvider);
                },
                child: Text(strings.reviewNext),
              ),
            ] else
              FilledButton(
                onPressed: _saving || _selected == null
                    ? null
                    : () => _save(question),
                child: Text(_saving ? strings.introSaving : strings.introCheck),
              ),
            if (_failed)
              Semantics(liveRegion: true, child: Text(strings.reviewSaveError)),
            if (_failed)
              TextButton(
                onPressed: () => ref.invalidate(dueReviewsProvider),
                child: Text(strings.catalogRetry),
              ),
          ],
        );
      },
    );
  }
}
