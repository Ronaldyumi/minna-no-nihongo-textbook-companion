import '../../ancestor_navigation.dart';
import '../dialogue/voice_menu.dart';

import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../language.dart';
import '../dialogue/speak_text.dart';

List<List<dynamic>> parseReading(String input) {
  final data = jsonDecode(input) as Map<String, dynamic>;
  if (data['version'] != 1) {
    throw const FormatException('Unknown reading bundle');
  }
  final rows = List<List<dynamic>>.from(data['texts'] as List);
  if (rows.isEmpty) {
    throw const FormatException('Empty reading bundle');
  }
  for (final row in rows) {
    if (row.length != 10 ||
        row.take(8).any((e) => e is! String || e.trim().isEmpty)) {
      throw const FormatException('Invalid passage');
    }
    for (final question in row.skip(8)) {
      if (question is! List ||
          question.length != 6 ||
          question[2] is! List ||
          (question[2] as List).length != 3 ||
          (question[2] as List).toSet().length != 3 ||
          question[3] is! int ||
          question[3] < 0 ||
          question[3] > 2) {
        throw const FormatException('Invalid reading question');
      }
    }
  }
  return rows;
}

final _data = FutureProvider(
  (ref) async => parseReading(
    await rootBundle.loadString('assets/lessons/reading.v1.json'),
  ),
);

class ReadingPage extends ConsumerStatefulWidget {
  const ReadingPage({super.key});
  @override
  ConsumerState<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends ConsumerState<ReadingPage> {
  int _text = 0, _step = 0, _score = 0;
  int? _answer;
  bool _test = false, _hint = false;
  void _reset() {
    _step = 0;
    _score = 0;
    _answer = null;
    _hint = false;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final h = Localizations.localeOf(context).scriptCode == 'Hant';
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(t.readingTitle),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: ref
                .watch(_data)
                .when(
                  loading: () => [const LinearProgressIndicator()],
                  error: (_, _) => [
                    Text(t.catalogReadError),
                    TextButton(
                      onPressed: () => ref.invalidate(_data),
                      child: Text(t.catalogRetry),
                    ),
                  ],
                  data: (items) {
                    final count = _test ? items.length * 2 : 2;
                    final done = _step >= count;
                    final row = items[_test && !done ? _step ~/ 2 : _text];
                    final question = row[8 + _step % 2] as List;
                    return [
                      Wrap(
                        spacing: 8,
                        children: [
                          ChoiceChip(
                            label: Text(t.readingStudy),
                            selected: !_test,
                            onSelected: (_) {
                              if (_test) {
                                setState(() {
                                  _test = false;
                                  _reset();
                                });
                              }
                            },
                          ),
                          ChoiceChip(
                            label: Text(t.readingTest),
                            selected: _test,
                            onSelected: (_) {
                              if (!_test) {
                                setState(() {
                                  _test = true;
                                  _reset();
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      if (!_test)
                        DropdownButton<int>(
                          isExpanded: true,
                          value: _text,
                          items: [
                            for (final (i, text) in items.indexed)
                              DropdownMenuItem(
                                value: i,
                                child: Text(text[h ? 1 : 0] as String),
                              ),
                          ],
                          onChanged: (i) {
                            if (i != null && i != _text) {
                              setState(() {
                                _text = i;
                                _reset();
                              });
                            }
                          },
                        ),
                      if (_test) Text(t.readingTestNote),
                      if (!done || !_test) ...[
                        if (_test) Text(row[h ? 1 : 0] as String),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: _test
                                ? Text(
                                    row[2] as String,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (final sentence
                                          in (row[2] as String)
                                              .split('。')
                                              .where(
                                                (part) =>
                                                    part.trim().isNotEmpty,
                                              ))
                                        SpeakText(
                                          '${sentence.trim()}。',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge,
                                        ),
                                    ],
                                  ),
                          ),
                        ),
                        if (!_test)
                          TextButton(
                            onPressed: () => setState(() => _hint = !_hint),
                            child: Text(
                              _hint ? t.dialogueHide : t.readingHints,
                            ),
                          ),
                        if (_hint && !_test)
                          Text(
                            '${row[3]}\n\n${row[h ? 7 : 6]}\n\n${row[h ? 5 : 4]}',
                          ),
                      ],
                      if (done) ...[
                        Semantics(
                          liveRegion: true,
                          child: Text('${t.kanaScore}：$_score / $count'),
                        ),
                        if (_test)
                          Text(_score >= 5 ? t.readingReady : t.readingReview),
                        FilledButton(
                          onPressed: () => setState(_reset),
                          child: Text(t.reviewAgain),
                        ),
                      ] else ...[
                        Text('${_step + 1} / $count'),
                        Text(question[h ? 1 : 0] as String),
                        for (final (index, label) in List<String>.from(
                          question[2] as List,
                        ).indexed)
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Semantics(
                              selected: _answer == index,
                              child: OutlinedButton(
                                onPressed: _answer != null
                                    ? null
                                    : () => setState(() {
                                        _answer = index;
                                        if (index == question[3]) {
                                          _score++;
                                        }
                                      }),
                                child: Text(label),
                              ),
                            ),
                          ),
                        if (_answer != null) ...[
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              '${_answer == question[3] ? t.introCorrect : t.kanaCorrection} ${question[h ? 5 : 4]}',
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
                      ],
                    ];
                  },
                ),
          ),
        ),
      ),
    );
  }
}
