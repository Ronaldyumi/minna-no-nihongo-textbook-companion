import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../dialogue/dialogue_data.dart';
import '../../dialogue/speak_text.dart';
import '../application/intro_lesson.dart';
import '../application/lesson_units.dart';

class LessonUnitCards extends StatelessWidget {
  const LessonUnitCards({
    required this.lessonId,
    required this.unit,
    super.key,
  });
  final String lessonId;
  final LessonUnit unit;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final hant = Localizations.localeOf(context).scriptCode == 'Hant';
    String local(LocalText s) => hant ? s.hant : s.hans;
    return Column(
      children: [
        Card(
          child: ExpansionTile(
            maintainState: true,
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(t.unitKanjiReading),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final word in unit.vocab)
                if (RegExp(r'[一-龯]').hasMatch(word.ja))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: SpeakText(word.ja),
                    subtitle: Text('${word.kana} · ${local(word.meaning)}'),
                  ),
              const Divider(),
              Text(t.unitPassage),
              for (final sentence in unit.reading) SpeakText(sentence),
              ExpansionTile(
                title: Text(t.unitTranslation),
                children: [Text(local(unit.translation))],
              ),
              _ReadingCheck(quiz: unit.readingQuiz),
            ],
          ),
        ),
        Card(
          child: ExpansionTile(
            leading: const Icon(Icons.headphones),
            title: Text(t.dialogueTitle),
            childrenPadding: const EdgeInsets.all(16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(local(unit.listening)),
              OutlinedButton.icon(
                onPressed: () => context.go(
                  '/courses/$lessonId/dialogue?scene=${unit.scene}',
                ),
                icon: const Icon(Icons.volume_up),
                label: Text(t.lessonListenPractice),
              ),
            ],
          ),
        ),
        Card(
          child: ExpansionTile(
            leading: const Icon(Icons.translate),
            title: Text(t.unitGrammarVocabulary),
            childrenPadding: const EdgeInsets.all(16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(local(unit.grammar)),
              for (final word in unit.vocab)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: SpeakText(word.ja),
                  subtitle: Text('${word.kana} · ${local(word.meaning)}'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReadingCheck extends StatefulWidget {
  const _ReadingCheck({required this.quiz});
  final DialogueQuiz quiz;
  @override
  State<_ReadingCheck> createState() => _ReadingCheckState();
}

class _ReadingCheckState extends State<_ReadingCheck> {
  int? _picked;
  @override
  Widget build(BuildContext context) {
    final quiz = widget.quiz;
    final t = AppLocalizations.of(context)!;
    final hant = Localizations.localeOf(context).scriptCode == 'Hant';
    String local(LocalText s) => hant ? s.hant : s.hans;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          local(quiz.prompt),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        for (final (i, c) in quiz.choices.indexed)
          OutlinedButton(
            onPressed: _picked == null
                ? () => setState(() => _picked = i)
                : null,
            child: Text(local(c)),
          ),
        if (_picked != null) ...[
          Semantics(
            liveRegion: true,
            child: Text(
              '${_picked == quiz.answer ? t.introCorrect : t.kanaCorrection} ${local(quiz.why)}',
            ),
          ),
          TextButton(
            onPressed: () => setState(() => _picked = null),
            child: Text(t.reviewAgain),
          ),
        ],
      ],
    );
  }
}
