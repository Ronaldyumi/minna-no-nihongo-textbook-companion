import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';

typedef ListeningQuestion = ({List<String> choices, int answer, String kana});

List<ListeningQuestion> makeListeningSet(
  List<List<String>> rows,
  Random random,
) {
  final distinct = <String, String>{
    for (final row in rows) row[0]: row[1],
  }.entries.toList()..shuffle(random);
  final questions = <ListeningQuestion>[];
  for (final target in distinct.take(5)) {
    final distractors =
        distinct
            .where(
              (word) => word.key != target.key && word.value != target.value,
            )
            .toList()
          ..shuffle(random);
    if (distractors.length < 2) continue;
    final choices = [target.key, ...distractors.take(2).map((e) => e.key)]
      ..shuffle(random);
    questions.add((
      choices: choices,
      answer: choices.indexOf(target.key),
      kana: target.value,
    ));
  }
  return questions;
}

class WordListeningQuiz extends StatefulWidget {
  const WordListeningQuiz({required this.words, super.key});
  final List<List<String>> words;
  @override
  State<WordListeningQuiz> createState() => _WordListeningQuizState();
}

class _WordListeningQuizState extends State<WordListeningQuiz> {
  final _random = Random();
  late List<ListeningQuestion> _questions = makeListeningSet(
    widget.words,
    _random,
  );
  int _index = 0, _score = 0, _token = 0;
  int? _choice;
  String? _status;
  Future<String>? _questionVoice;
  bool _heard = false;

  void _resetQuestion() {
    _token++;
    stopLocalSpeech();
    _choice = null;
    _status = null;
    _heard = false;
    _questionVoice = null;
  }

  @override
  void dispose() {
    _token++;
    if (_status == 'playing') stopLocalSpeech();
    super.dispose();
  }

  Future<void> _play(ListeningQuestion question, double rate) async {
    final token = ++_token;
    setState(() => _status = 'playing');
    final voice = await (_questionVoice ??= currentStudyVoice());
    if (!mounted || token != _token) return;
    final outcome = await playLocalSpeech(
      question.choices[question.answer],
      rate,
      voice: voice,
    );
    if (!mounted || token != _token) return;
    setState(() {
      _status = outcome;
      if (outcome == 'played') _heard = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (!bundledDialoguePlayback || _questions.isEmpty) {
      return Text(t.dialogueUnavailable);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.wordListeningDirections),
        if (_index >= _questions.length) ...[
          Semantics(
            liveRegion: true,
            child: Text('${t.kanaScore}：$_score / ${_questions.length}'),
          ),
          FilledButton(
            onPressed: () => setState(() {
              _resetQuestion();
              _index = 0;
              _score = 0;
              _questions = makeListeningSet(widget.words, _random);
            }),
            child: Text(t.reviewAgain),
          ),
        ] else ...[
          Text('${_index + 1} / ${_questions.length}'),
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _play(_questions[_index], 1),
                icon: const Icon(Icons.volume_up),
                label: Text(t.wordListen),
              ),
              OutlinedButton(
                onPressed: () => _play(_questions[_index], .75),
                child: Text(t.dialogueSlow),
              ),
            ],
          ),
          if (_status == 'playing') Text(t.dialoguePlaying),
          if (_status == 'error' || _status == 'unavailable')
            Semantics(liveRegion: true, child: Text(t.dialogueAudioError)),
          for (final (i, word) in _questions[_index].choices.indexed)
            OutlinedButton(
              onPressed: !_heard || _choice != null
                  ? null
                  : () => setState(() {
                      _choice = i;
                      if (i == _questions[_index].answer) _score++;
                    }),
              child: Text(word),
            ),
          if (_choice != null) ...[
            Semantics(
              liveRegion: true,
              child: Text(
                '${_choice == _questions[_index].answer ? t.introCorrect : t.kanaCorrection} '
                '${_questions[_index].choices[_questions[_index].answer]}（${_questions[_index].kana}）',
              ),
            ),
            FilledButton(
              onPressed: () => setState(() {
                _resetQuestion();
                _index++;
              }),
              child: Text(t.kanaNext),
            ),
          ],
        ],
      ],
    );
  }
}
