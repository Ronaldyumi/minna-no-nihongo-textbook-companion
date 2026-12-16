import '../../ancestor_navigation.dart';
import '../dialogue/voice_menu.dart';

import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../language.dart';
import '../dialogue/speak_text.dart';
import 'word_listening_quiz.dart';

typedef _Reference = ({
  List<List<String>> words,
  List<List<String>> grammar,
  List<List<Object?>> drills,
});

final _referenceProvider = FutureProvider<_Reference>((ref) async {
  final data = jsonDecode(
    await rootBundle.loadString('assets/lessons/quick-reference.v1.json'),
  ) as Map<String, dynamic>;
  if (data['version'] != 1) {
    throw const FormatException('Unknown starter reference version');
  }
  List<List<String>> lines(String key) => [
    for (final entry in data[key] as List) List<String>.from(entry as List),
  ];
  final words = lines('words');
  final grammar = lines('grammar');
  final drills = (data['drills'] as List)
      .map((entry) => List<Object?>.from(entry as List))
      .toList();
  if (words.isEmpty ||
      grammar.isEmpty ||
      drills.isEmpty ||
      words.any((entry) => entry.length != 5) ||
      grammar.any((entry) => entry.length != 6) ||
      drills.any(
        (entry) =>
            entry.length != 6 ||
            entry[2] is! List ||
            entry[3] is! int ||
            (entry[3] as int) < 0 ||
            (entry[3] as int) >= (entry[2] as List).length,
      )) {
    throw const FormatException('Invalid starter reference');
  }
  return (words: words, grammar: grammar, drills: drills);
});

class ReferencePage extends ConsumerStatefulWidget {
  const ReferencePage({super.key});
  @override
  ConsumerState<ReferencePage> createState() => _ReferencePageState();
}

class _ReferencePageState extends ConsumerState<ReferencePage> {
  int _section = 0;
  final _search = TextEditingController();
  int _step = 0;
  int? _answer;
  int _score = 0;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final traditional = Localizations.localeOf(context).scriptCode == 'Hant';
    final library = ref.watch(_referenceProvider);
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(t.referenceTitle),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final (index, label) in [
                      t.referenceWords,
                      t.referenceGrammar,
                      t.referencePractice,
                      t.wordListeningTitle,
                    ].indexed)
                      ChoiceChip(
                        label: Text(label),
                        selected: _section == index,
                        onSelected: (_) => setState(() => _section = index),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                ...library.when(
                  loading: () => [const LinearProgressIndicator()],
                  error: (_, _) => [
                    Text(t.catalogReadError),
                    TextButton(
                      onPressed: () => ref.invalidate(_referenceProvider),
                      child: Text(t.catalogRetry),
                    ),
                  ],
                  data: (content) => switch (_section) {
                    0 => _wordList(t, content, traditional),
                    1 => [
                      for (final row in content.grammar)
                        Card(
                          child: ListTile(
                            title: Text(row[0]),

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SpeakText(row[1]),
                                Text(
                                  '${row[traditional ? 5 : 4]}\n${row[traditional ? 3 : 2]}',
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                    2 => _exercise(t, content, traditional),
                    _ => [WordListeningQuiz(words: content.words)],
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _wordList(
    AppLocalizations t,
    _Reference content,
    bool traditional,
  ) {
    final query = _search.text.trim().toLowerCase();
    final rows = content.words
        .where((word) => word.any((part) => part.toLowerCase().contains(query)))
        .toList();
    return [
      TextField(
        controller: _search,
        decoration: InputDecoration(
          labelText: t.referenceSearch,
          prefixIcon: const Icon(Icons.search),
        ),
        onChanged: (_) => setState(() {}),
      ),
      const SizedBox(height: 8),
      if (rows.isEmpty) Text(t.referenceNoResults),
      for (final word in rows)
        Card(
          child: ListTile(
            title: SpeakText(word[0]),
            subtitle: Text(
              '${word[1]} · ${word[2]}\n${word[traditional ? 4 : 3]}',
            ),
          ),
        ),
    ];
  }

  List<Widget> _exercise(
    AppLocalizations t,
    _Reference content,
    bool traditional,
  ) {
    if (_step >= content.drills.length) {
      return [
        Text('${t.kanaScore}：$_score / ${content.drills.length}'),
        Text(t.kanaSessionNote),
        FilledButton(
          onPressed: () => setState(() {
            _step = 0;
            _answer = null;
            _score = 0;
          }),
          child: Text(t.reviewAgain),
        ),
      ];
    }
    final row = content.drills[_step];
    final choices = List<String>.from(row[2] as List);
    final correct = row[3] as int;
    return [
      Text('${_step + 1} / ${content.drills.length}'),
      Text(
        row[traditional ? 1 : 0] as String,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      for (final (index, label) in choices.indexed)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Semantics(
            selected: _answer == index,
            child: OutlinedButton(
              onPressed: _answer != null
                  ? null
                  : () => setState(() {
                      _answer = index;
                      if (index == correct) _score++;
                    }),
              child: Text(label),
            ),
          ),
        ),
      if (_answer != null) ...[
        Semantics(
          liveRegion: true,
          child: Text(
            '${_answer == correct ? t.introCorrect : t.kanaCorrection} ${row[traditional ? 5 : 4]}',
          ),
        ),
        FilledButton(
          onPressed: () => setState(() {
            _step++;
            _answer = null;
          }),
          child: Text(t.kanaNext),
        ),
      ],
    ];
  }
}
