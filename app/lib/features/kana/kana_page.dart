import '../../ancestor_navigation.dart';
import '../dialogue/voice_menu.dart';

import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../language.dart';
import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';
import 'kana_data.dart';

class KanaPage extends StatefulWidget {
  const KanaPage({super.key});
  @override
  State<KanaPage> createState() => _KanaPageState();
}

class _KanaPageState extends State<KanaPage> {
  int? _row;
  bool _katakana = false;
  bool _characterAnswer = false;
  List<KanaQuestion> _questions = [];
  int _index = 0;
  int _score = 0;
  KanaSymbol? _answer;
  String? _playingKana;
  bool _audioFailed = false;
  bool _readingAll = false;
  int _audioToken = 0;

  void _endAudio() {
    _audioToken++;
    if (_playingKana != null || _readingAll) stopLocalSpeech();
    _readingAll = false;
    _playingKana = null;
    _audioFailed = false;
  }

  Future<void> _say(String glyph) async {
    setState(() {
      _endAudio();
      _playingKana = glyph;
      _audioFailed = false;
    });
    final token = _audioToken;
    final result = await playLocalSpeech(glyph, 1);
    if (!mounted || token != _audioToken) return;
    setState(() {
      _playingKana = null;
      _audioFailed = result == 'error' || result == 'unavailable';
    });
  }

  Future<void> _sayAll() async {
    final glyphs = kanaRows.expand((row) => row.symbols).map(_symbol).toList();
    setState(() {
      _endAudio();
      _row = null;
      _readingAll = true;
    });
    final token = _audioToken;
    try {
      final voice = await currentStudyVoice();
      for (final glyph in glyphs) {
        if (!mounted || token != _audioToken) return;
        setState(() => _playingKana = glyph);
        final result = await playLocalSpeech(glyph, 1, voice: voice);
        if (!mounted || token != _audioToken) return;
        if (result != 'played') {
          if (result != 'stopped') setState(() => _audioFailed = true);
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 160));
      }
    } finally {
      if (mounted && token == _audioToken) {
        setState(() {
          _playingKana = null;
          _readingAll = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _endAudio();
    super.dispose();
  }

  void _clear() {
    _endAudio();
    _questions = [];
    _index = 0;
    _score = 0;
    _answer = null;
  }

  String _symbol(KanaSymbol item) => _katakana ? item.katakana : item.hiragana;
  String _display(KanaSymbol item, bool character) =>
      character ? _symbol(item) : item.reading;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final quiz = _questions.isNotEmpty;
    final done = quiz && _index == _questions.length;
    final scrollId = (quiz, _index);
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(t.kanaTitle),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              key: ValueKey(scrollId),
              padding: const EdgeInsets.all(16),
              children: [
                Text(t.kanaDescription),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(t.kanaHiragana),
                      selected: !_katakana,
                      onSelected: (_) => setState(() {
                        _katakana = false;
                        _clear();
                      }),
                    ),
                    ChoiceChip(
                      label: Text(t.kanaKatakana),
                      selected: _katakana,
                      onSelected: (_) => setState(() {
                        _katakana = true;
                        _clear();
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                if (!quiz) ...[
                  if (bundledDialoguePlayback)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        onPressed: _readingAll
                            ? () => setState(_endAudio)
                            : _sayAll,
                        icon: Icon(_readingAll ? Icons.stop : Icons.volume_up),
                        label: Text(
                          _readingAll ? t.kanaStopAll : t.kanaReadAll,
                        ),
                      ),
                    ),
                  DropdownButton<int>(
                    value: _row ?? -1,
                    onChanged: (value) => setState(() {
                      _endAudio();
                      _row = value == -1 ? null : value;
                    }),
                    items: [
                      DropdownMenuItem(value: -1, child: Text(t.kanaAll)),
                      for (final (index, row) in kanaRows.indexed)
                        DropdownMenuItem(
                          value: index,
                          child: Text(
                            '${row.label}  ${_symbol(row.symbols.first)}',
                          ),
                        ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      FilledButton(
                        onPressed: () => _start(false),
                        child: Text(t.kanaGuessReading),
                      ),
                      OutlinedButton(
                        onPressed: () => _start(true),
                        child: Text(t.kanaGuessCharacter),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(t.kanaWoNote),
                  if (bundledDialoguePlayback) Text(t.kanaTapHelp),
                  const SizedBox(height: 12),
                  for (final row
                      in (_row == null ? kanaRows : [kanaRows[_row!]])) ...[
                    Text(
                      row.label,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Wrap(
                      spacing: 6,
                      children: [
                        for (final item in row.symbols)
                          _audioTile(context, t, item),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ] else if (done) ...[
                  Text(
                    '${t.kanaScore}：$_score / ${_questions.length}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(t.kanaSessionNote),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () => _start(_characterAnswer),
                    child: Text(t.reviewAgain),
                  ),
                ] else ...[
                  Text('${_index + 1} / ${_questions.length}'),
                  _buildQuestion(context, t, _questions[_index]),
                ],
                if (_audioFailed)
                  Semantics(
                    liveRegion: true,
                    child: Text(t.dialogueAudioError),
                  ),
                if (quiz)
                  TextButton(
                    onPressed: () => setState(_clear),
                    child: Text(t.kanaBackToChart),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _audioTile(BuildContext context, AppLocalizations t, KanaSymbol item) {
    final glyph = _symbol(item);
    final theme = Theme.of(context);
    final playing = _playingKana == glyph;
    if (!bundledDialoguePlayback) {
      return SizedBox(
        width: 46,
        child: Column(children: [Text(glyph), Text(item.reading)]),
      );
    }
    return Semantics(
      button: true,
      label: '${t.kanaPlay} $glyph · ${item.reading}',
      onTap: () => _say(glyph),
      excludeSemantics: true,
      child: Material(
        color: playing
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _say(glyph),
          child: SizedBox(
            width: 48,
            height: 54,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(glyph, style: theme.textTheme.headlineSmall),
                Text(item.reading),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _start(bool characterAnswer) {
    setState(() {
      _clear();
      _characterAnswer = characterAnswer;
      _questions = kanaPractice(_row, Random());
    });
  }

  Widget _buildQuestion(
    BuildContext context,
    AppLocalizations t,
    KanaQuestion question,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(_characterAnswer ? t.kanaGuessCharacter : t.kanaGuessReading),
      Text(
        _display(question.target, !_characterAnswer),
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      Wrap(
        spacing: 8,
        children: [
          for (final choice in question.choices)
            Semantics(
              selected: _answer == choice,
              child: OutlinedButton(
                onPressed: _answer != null
                    ? null
                    : () => setState(() {
                        _answer = choice;
                        if (choice == question.target) _score++;
                      }),
                child: Text(_display(choice, _characterAnswer)),
              ),
            ),
        ],
      ),
      if (_answer != null) ...[
        if (bundledDialoguePlayback) _audioTile(context, t, question.target),
        Semantics(
          liveRegion: true,
          child: Text(
            '${_answer == question.target ? t.introCorrect : t.kanaCorrection} ${_symbol(question.target)} = ${question.target.reading}',
          ),
        ),
        FilledButton(
          onPressed: () => setState(() {
            _endAudio();
            _index++;
            _answer = null;
          }),
          child: Text(t.kanaNext),
        ),
      ],
    ],
  );
}
