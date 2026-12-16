import 'dart:math';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'play_full_dialogue.dart';

import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';
import '../dialogue/voice_menu.dart';
import 'batch_e2_data.dart';
import 'pdf_lesson_one_vocabulary.dart';

typedef StudyWord = (String, String, String);

class EditionTwoLesson {
  const EditionTwoLesson(
    this.number,
    this.title,
    this.words,
    this.extra,
    this.dialogue,
    this.patterns,
    this.examples,
  );
  final int number;
  final String title;
  final List<StudyWord> words;
  final List<StudyWord> extra;
  final List<(String, String)> dialogue;
  final List<String> patterns;
  final List<String> examples;
}

class EditionTwoLessonContent extends StatelessWidget {
  const EditionTwoLessonContent({required this.lesson, super.key});
  final EditionTwoLesson lesson;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        '课文｜${lesson.title}',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const Text('第 2 版 · 内容来自你提供的本机 PDF'),
      const SizedBox(height: 8),
      _panel(
        '本课词汇（${lesson.words.length + lesson.extra.length} 条）',
        Icons.translate_outlined,
        [
          _panel('主词汇（${lesson.words.length} 条）', Icons.list_alt_outlined, [
            for (final (i, (ja, kana, cn)) in lesson.words.indexed)
              _StudyRow(ja: ja, hint: kana, meaning: cn, prefix: '${i + 1}.'),
          ]),
          if (lesson.extra.isNotEmpty)
            _panel('补充词汇（${lesson.extra.length} 条）', Icons.add_circle_outline, [
              for (final (ja, kana, cn) in lesson.extra)
                _StudyRow(ja: ja, hint: kana, meaning: cn),
            ]),
        ],
      ),
      _panel(
        '会话｜${lesson.title}',
        Icons.forum_outlined,
        [
          PlayFullDialogue(lines: lesson.dialogue.map((row) => row.$2)),
          for (final (speaker, ja) in lesson.dialogue)
            _StudyRow(ja: ja, prefix: speaker, slow: true),
        ],
        expanded: true,
        stopOnCollapse: true,
      ),
      _panel('文型（${lesson.patterns.length} 条）', Icons.menu_book_outlined, [
        for (final (i, ja) in lesson.patterns.indexed)
          _StudyRow(ja: ja, prefix: '${i + 1}.', slow: true),
      ]),
      _panel('例句', Icons.auto_stories_outlined, [
        for (final ja in lesson.examples) _StudyRow(ja: ja, slow: true),
      ]),
      _panel('汉字与阅读', Icons.article_outlined, [
        const Text('先看含汉字的词，再结合本课例句阅读。'),
        for (final (ja, kana, meaning)
            in lesson.words
                .where(
                  (w) =>
                      w.$2.isNotEmpty &&
                      w.$2 != w.$1 &&
                      RegExp(r'[一-龯]').hasMatch(w.$1),
                )
                .take(4))
          _StudyRow(ja: ja, hint: kana, meaning: meaning),
        for (final ja in lesson.examples.take(2)) _StudyRow(ja: ja, slow: true),
      ]),
      _panel('练一练｜词汇自测', Icons.edit_note, [
        WordReview(key: ValueKey(lesson.number), words: lesson.words, limit: 8),
      ]),
    ],
  );
}

Widget _panel(
  String title,
  IconData icon,
  List<Widget> body, {
  bool expanded = false,
  bool stopOnCollapse = false,
}) => Card(
  child: ExpansionTile(
    key: PageStorageKey(title),
    leading: Icon(icon),
    title: Text(title),
    initiallyExpanded: expanded,
    onExpansionChanged: stopOnCollapse
        ? (open) {
            if (!open) stopLocalSpeech();
          }
        : null,
    expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
    childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
    children: body,
  ),
);

class _StudyRow extends StatelessWidget {
  const _StudyRow({
    required this.ja,
    this.hint = '',
    this.meaning = '',
    this.prefix = '',
    this.slow = false,
  });
  final String ja;
  final String hint;
  final String meaning;
  final String prefix;
  final bool slow;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (prefix.isNotEmpty)
          Text(prefix, style: Theme.of(context).textTheme.labelLarge),
        Wrap(
          children: [
            _Speak(ja, label: ja),
            if (slow) _Speak(ja, label: '慢速', rate: 0.75),
          ],
        ),
        if (hint.isNotEmpty && hint != ja) Text(hint),
        if (meaning.isNotEmpty) Text(meaning),
      ],
    ),
  );
}

class _Speak extends StatelessWidget {
  const _Speak(this.ja, {required this.label, this.rate = 1});
  final String ja;
  final String label;
  final double rate;
  @override
  Widget build(BuildContext context) => TextButton.icon(
    icon: const Icon(Icons.volume_up_outlined, size: 18),
    label: Text(label),
    onPressed: () async {
      final status = await playLocalSpeech(ja, rate);
      if (context.mounted && status != 'played' && status != 'stopped') {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('此条暂不能播放。')));
      }
    },
  );
}

List<StudyWord> _reviewWordsFor(int number) => number == 1
    ? pdfLessonOneMainWords
    : editionTwoLessons[number]?.words ?? [];

List<StudyWord> batchReviewWords(int end, {int count = 5}) => [
  for (var number = end - count + 1; number <= end; number++)
    ..._reviewWordsFor(number),
];

class EditionTwoReviewPage extends StatelessWidget {
  const EditionTwoReviewPage(
    this.end, {
    required this.bookPath,
    this.stage = false,
    super.key,
  });
  final int end;
  final String bookPath;
  final bool stage;
  int get start => end - (stage ? 24 : 4);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('第 $start–$end 课${stage ? '阶段' : '综合'}复习'),
      actions: const [VoiceMenu()],
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Wrap(
              children: [
                TextButton(
                  onPressed: () => context.go('/'),
                  child: const Text('首页'),
                ),
                TextButton(
                  onPressed: () => context.go('/books'),
                  child: const Text('教材目录'),
                ),
                TextButton(
                  onPressed: () => context.go(bookPath),
                  child: const Text('课程目录'),
                ),
              ],
            ),
            Text(stage ? '每课随机抽一题，共 25 题。包含听音与词义练习。' : '随机混合听音与词义题；选完可点读正确单词。'),
            _panel('本组例句跟读', Icons.headphones_outlined, [
              for (var number = start; number <= end; number++)
                if (number == 1)
                  const _StudyRow(
                    ja: 'わたしはマイク・ミラーです。',
                    prefix: '第 1 课',
                    slow: true,
                  )
                else if (editionTwoLessons[number] case final lesson?)
                  _StudyRow(
                    ja: lesson.patterns.first,
                    prefix: '第 $number 课',
                    slow: true,
                  ),
            ]),

            WordReview(
              key: ValueKey((end, stage)),
              words: batchReviewWords(end, count: stage ? 25 : 5),
              limit: stage ? 25 : 15,
              groups: stage
                  ? [
                      for (var number = start; number <= end; number++)
                        _reviewWordsFor(number),
                    ]
                  : null,
            ),
          ],
        ),
      ),
    ),
  );
}

typedef BatchQuestion = (StudyWord, List<String>, bool);
final _lastDraw = <String, String>{};

List<BatchQuestion> buildWordQuestions(
  List<StudyWord> words,
  int limit, {
  String? last,
  List<List<StudyWord>>? groups,
}) {
  final eligible = <String, StudyWord>{};
  for (final row in words) {
    if (row.$1.isNotEmpty && row.$3.trim().isNotEmpty) {
      eligible.putIfAbsent(row.$3.trim(), () => row);
    }
  }
  final pool = eligible.values.toList();
  if (pool.length < 3) return [];
  final rng = Random();
  pool.shuffle(rng);
  final count = min(pool.length, limit);
  String signature(List<StudyWord> rows) =>
      (rows.map((x) => x.$1).toList()..sort()).join('|');
  final groupPools = groups
      ?.map(
        (rows) => rows
            .where((row) => row.$1.isNotEmpty && row.$3.trim().isNotEmpty)
            .toList(),
      )
      .where((rows) => rows.isNotEmpty)
      .toList();
  final chosen = groupPools == null
      ? pool.take(count).toList()
      : [for (final rows in groupPools) rows[rng.nextInt(rows.length)]];
  if (chosen.length > 1 && signature(chosen) == last) {
    final used = chosen.map((row) => row.$1).toSet();
    for (var i = 0; i < chosen.length; i++) {
      final alternatives = (groupPools?[i] ?? pool)
          .where((row) => !used.contains(row.$1))
          .toList();
      if (alternatives.isNotEmpty) {
        chosen[i] = alternatives[rng.nextInt(alternatives.length)];
        break;
      }
    }
  }
  return [
    for (final (i, row) in chosen.indexed)
      (
        row,
        [
          row.$3,
          ...(pool
                  .where((other) => other.$3 != row.$3 && other.$1 != row.$1)
                  .toList()
                ..shuffle(rng))
              .take(2)
              .map((x) => x.$3),
        ]..shuffle(rng),
        i.isEven,
      ),
  ];
}

class WordReview extends StatefulWidget {
  const WordReview({
    required this.words,
    required this.limit,
    this.groups,
    super.key,
  });
  final List<StudyWord> words;
  final int limit;
  final List<List<StudyWord>>? groups;
  @override
  State<WordReview> createState() => _WordReviewState();
}

class _WordReviewState extends State<WordReview> {
  var index = 0, score = 0;
  String? answer;
  late List<BatchQuestion> questions;

  @override
  void initState() {
    super.initState();
    reset();
  }

  void reset() {
    final key = '${widget.limit}:${widget.words.map((x) => x.$1).join('|')}';
    questions = buildWordQuestions(
      widget.words,
      widget.limit,
      last: _lastDraw[key],
      groups: widget.groups,
    );
    _lastDraw[key] = (questions.map((x) => x.$1.$1).toList()..sort()).join('|');
    index = 0;
    score = 0;
    answer = null;
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) return const Text('暂无可用题目。');
    if (index == questions.length) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('答对 $score / ${questions.length} 题'),
          FilledButton(
            onPressed: () => setState(reset),
            child: const Text('重新抽题'),
          ),
        ],
      );
    }
    final (row, choices, listening) = questions[index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('第 ${index + 1} / ${questions.length} 题'),
        if (listening && answer == null) ...[
          const Text('听日语，选中文意思。'),
          _Speak(row.$1, label: '播放题目'),
        ] else
          _Speak(row.$1, label: row.$1),
        for (final option in choices)
          OutlinedButton(
            onPressed: answer == null
                ? () => setState(() {
                    answer = option;
                    if (option == row.$3) score++;
                  })
                : null,
            child: Text(option),
          ),
        if (answer != null) ...[
          Text(answer == row.$3 ? '答对了：${row.$3}' : '正确答案：${row.$3}'),
          FilledButton(
            onPressed: () => setState(() {
              stopLocalSpeech();
              answer = null;
              index++;
            }),
            child: Text(index + 1 == questions.length ? '看结果' : '下一题'),
          ),
        ],
      ],
    );
  }
}
