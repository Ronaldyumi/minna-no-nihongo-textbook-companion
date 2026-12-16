import '../../../ancestor_navigation.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../language.dart';
import '../../../l10n/app_localizations.dart';
import '../../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../../dialogue/speech_web.dart';
import '../../dialogue/voice_menu.dart';
import '../../dialogue/speak_text.dart';
import '../application/intro_lesson.dart';
import '../application/lesson_units.dart';
import 'intro_lesson_page.dart' show lessonTitle;

String chapterTitle(AppLocalizations t, int end) =>
    t.chapterTitle(end - lessonsPerChapter + 1, end);

String stageTitle(AppLocalizations t, int end) =>
    t.stageTitle(end - lessonsPerStage + 1, end);

class ChapterReviewPage extends ConsumerStatefulWidget {
  const ChapterReviewPage({required this.end, this.stage = false, super.key});
  final bool stage;
  final int end;
  @override
  ConsumerState<ChapterReviewPage> createState() => _ChapterReviewPageState();
}

class _ChapterReviewPageState extends ConsumerState<ChapterReviewPage> {
  List<ChapterQuestion>? _questions;
  int _step = 0, _score = 0, _token = 0;
  int? _picked;
  String? _status;
  bool _heard = false;
  Future<String>? _voice;
  void _clearAudio() {
    _token++;
    if (_status == 'playing') stopLocalSpeech();
    _status = null;
    _voice = null;
    _heard = false;
  }

  @override
  void dispose() {
    _clearAudio();
    super.dispose();
  }

  Future<void> _play(
    String audio,
    double rate, {
    bool questionAudio = true,
  }) async {
    final token = ++_token;
    setState(() => _status = 'playing');
    final voice = await (_voice ??= currentStudyVoice());
    if (!mounted || token != _token) return;
    final result = await playLocalSpeech(audio, rate, voice: voice);
    if (!mounted || token != _token) return;
    setState(() {
      _status = result;
      if (result == 'played' && questionAudio) _heard = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final hant = Localizations.localeOf(context).scriptCode == 'Hant';
    String local(LocalText text) => hant ? text.hant : text.hans;
    final scope = (end: widget.end, stage: widget.stage);
    final data = ref.watch(chapterReviewProvider(scope));
    final draws = ref.read(reviewDrawsProvider);
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(inCourses: true),
        title: Text(
          widget.stage
              ? stageTitle(t, widget.end)
              : chapterTitle(t, widget.end),
        ),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              key: ValueKey(_step),
              padding: const EdgeInsets.all(20),
              children: data.when(
                loading: () => [const LinearProgressIndicator()],
                error: (_, _) => [
                  Text(t.catalogReadError),
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(chapterReviewProvider(scope)),
                    child: Text(t.catalogRetry),
                  ),
                ],
                data: (pool) {
                  final questions = _questions ??= draws.next(scope, pool);
                  if (_step >= questions.length) {
                    return [
                      Text(
                        '${t.kanaScore}：$_score / ${questions.length}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(t.reviewRandomNote),
                      FilledButton(
                        onPressed: () => setState(() {
                          _clearAudio();
                          _questions = draws.next(scope, pool);
                          _step = 0;
                          _score = 0;
                          _picked = null;
                        }),
                        child: Text(t.reviewAgain),
                      ),
                    ];
                  }
                  final item = questions[_step];
                  final skill = switch (item.skill) {
                    ChapterSkill.reading => t.unitKanjiReading,
                    ChapterSkill.listening => t.dialogueListen,
                    ChapterSkill.grammar => t.unitGrammarVocabulary,
                  };
                  return [
                    Text(t.reviewRandomNote),
                    Text('${_step + 1} / ${questions.length}'),
                    Text('${lessonTitle(t, item.lesson)} · $skill'),
                    const SizedBox(height: 12),
                    for (final sentence in item.passage) SpeakText(sentence),
                    if (item.audio case final audio?) ...[
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _play(audio, 1),
                            icon: const Icon(Icons.volume_up),
                            label: Text(t.dialogueNormal),
                          ),
                          OutlinedButton(
                            onPressed: () => _play(audio, .75),
                            child: Text(t.dialogueSlow),
                          ),
                        ],
                      ),
                    ],
                    if (_status == 'playing') Text(t.dialoguePlaying),
                    if (_status == 'error' || _status == 'unavailable')
                      Text(t.dialogueAudioError),
                    Text(
                      local(item.quiz.prompt),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    for (final (i, c) in item.quiz.choices.indexed)
                      Row(
                        children: [
                          Flexible(
                            child: OutlinedButton(
                              onPressed:
                                  _picked != null ||
                                      (item.audio != null && !_heard)
                                  ? null
                                  : () => setState(() {
                                      _picked = i;
                                      if (i == item.quiz.answer) _score++;
                                    }),
                              child: Text(local(c)),
                            ),
                          ),
                          if (bundledDialoguePlayback &&
                              (_picked != null || item.audio == null))
                            if (item.spokenChoices[i] case final key?)
                              IconButton(
                                tooltip: '${t.reviewAudioPlay}：${local(c)}',
                                icon: const Icon(Icons.volume_up_outlined),
                                onPressed: () =>
                                    _play(key, 1, questionAudio: false),
                              ),
                        ],
                      ),
                    if (_picked != null) ...[
                      if (item.audio case final transcript?)
                        TextButton.icon(
                          onPressed: () => _play(transcript, 1),
                          icon: const Icon(Icons.volume_up_outlined),
                          label: Text(transcript),
                        ),
                      if (bundledDialoguePlayback &&
                          item.reviewWords.isNotEmpty)
                        ExpansionTile(
                          title: Text(t.reviewAudioWords),
                          children: [
                            for (final word in item.reviewWords)
                              TextButton.icon(
                                onPressed: () =>
                                    _play(word, 1, questionAudio: false),
                                icon: const Icon(Icons.volume_up_outlined),
                                label: Text(word),
                              ),
                          ],
                        ),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          '${_picked == item.quiz.answer ? t.introCorrect : t.kanaCorrection} ${local(item.quiz.why)}',
                        ),
                      ),
                      FilledButton(
                        onPressed: () => setState(() {
                          _clearAudio();
                          _step++;
                          _picked = null;
                        }),
                        child: Text(t.kanaNext),
                      ),
                    ],
                  ];
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
