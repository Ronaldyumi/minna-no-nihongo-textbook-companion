import 'package:material_ui/material_ui.dart';

import 'play_full_dialogue.dart';

import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';
import 'lesson_one_data.dart';
import 'pdf_lesson_one_data.dart';
import 'pdf_lesson_one_vocabulary.dart';

class LessonOnePassage extends StatelessWidget {
  const LessonOnePassage({super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('课文｜初次见面', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('你提供的 PDF · 第 2 版 · 第 1 课'),
          const _PdfVocabulary(),
          const SizedBox(height: 16),
          ExpansionTile(
            key: const PageStorageKey('lesson-1-pdf-dialogue'),
            initiallyExpanded: true,
            title: const Text('会话｜初めまして'),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            onExpansionChanged: (expanded) {
              if (!expanded) stopLocalSpeech();
            },
            children: [
              PlayFullDialogue(
                lines: pdfLessonOneDialogue.map((row) => row.$2),
              ),
              for (final (speaker, ja, kana, meaning) in pdfLessonOneDialogue)
                _StudyLine(ja, kana, meaning, speaker: speaker, slow: true),
            ],
          ),
          const Divider(),
          ExpansionTile(
            title: const Text('文型（4 条）'),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (ja, kana, meaning) in pdfLessonOnePatterns)
                _StudyLine(ja, kana, meaning, slow: true),
            ],
          ),
          ExpansionTile(
            title: const Text('例句（5 组问答）'),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, (ja, kana, meaning))
                  in pdfLessonOneExamples.indexed) ...[
                if (i.isEven) Text('问答 ${i ~/ 2 + 1}'),
                _StudyLine(ja, kana, meaning, slow: true),
                if (i.isOdd) const Divider(),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}

class _PdfVocabulary extends StatelessWidget {
  const _PdfVocabulary();
  @override
  Widget build(BuildContext context) => ExpansionTile(
    key: const ValueKey('lesson-1-vocabulary'),
    leading: const Icon(Icons.translate_outlined),
    title: Text(
      '本课词汇（${pdfLessonOneMainWords.length + pdfLessonOneExtraWords.length} 条）',
    ),
    expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
    onExpansionChanged: (open) {
      if (!open) stopLocalSpeech();
    },
    children: [
      PlayFullDialogue.words(
        lines: [
          for (final (i, (ja, _, _)) in pdfLessonOneMainWords.indexed) ...[
            ja,
            for (final (number, altJa, _, _) in pdfLessonOneWordVariants)
              if (number == i + 1) altJa,
          ],
          for (final (ja, _, _) in pdfLessonOneExtraWords) ja,
        ],
      ),
      ExpansionTile(
        key: const ValueKey('lesson-1-vocabulary-main'),
        title: Text('主词汇（${pdfLessonOneMainWords.length} 条）'),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, (ja, kana, meaning))
              in pdfLessonOneMainWords.indexed) ...[
            _StudyLine(ja, kana, meaning, speaker: '${i + 1}.'),
            for (final (number, altJa, altKana, altMeaning)
                in pdfLessonOneWordVariants)
              if (number == i + 1)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: _StudyLine(altJa, altKana, altMeaning),
                ),
            const Divider(),
          ],
        ],
      ),
      ExpansionTile(
        key: const ValueKey('lesson-1-vocabulary-extra'),
        title: Text('补充词汇（${pdfLessonOneExtraWords.length} 条）'),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (ja, kana, meaning) in pdfLessonOneExtraWords)
            _StudyLine(ja, kana, meaning),
        ],
      ),
      const Padding(
        padding: EdgeInsets.all(8),
        child: Text('含「〜」的句型按示例点读：「こちらは〜さんです」用山田为例，「〜から来ました」用日本为例。'),
      ),
    ],
  );
}

class LessonOneSections extends StatelessWidget {
  const LessonOneSections({super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Section('语法与词汇', Icons.menu_book_outlined, [
        for (final (pattern, hint, ja, kana, meaning) in l1Grammar) ...[
          Text(pattern, style: Theme.of(context).textTheme.titleSmall),
          Text(hint),
          _StudyLine(ja, kana, meaning),
          const Divider(),
        ],
        Text('App 原创词汇速练', style: Theme.of(context).textTheme.titleSmall),
        for (final (ja, kana, meaning) in l1Words)
          _StudyLine(ja, kana, meaning),
      ]),
      _Section('听力与会话', Icons.headphones_outlined, [
        const Text('点课页上方的日语句子播放，或选慢速跟读。第一遍听名字，第二遍听对方问的是什么。'),
        const Text('轮到你：用自己的名字说一句自我介绍，再问对方是不是学生。App 不录音，也不评发音。'),
        ExpansionTile(
          title: const Text('另练：App 原创迎新对话'),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (speaker, ja, kana, meaning) in l1Dialogue)
              _StudyLine(ja, kana, meaning, speaker: speaker, slow: true),
          ],
        ),
      ]),
      _Section('汉字与阅读', Icons.auto_stories_outlined, [
        const Text('认读：学（がく，如「学生」「大学」）、生（せい，如「学生」）。「先生」整体读作 せんせい。'),
        const SizedBox(height: 8),
        const Text('原创短文：迎新名牌'),
        for (final (ja, kana, meaning) in l1Reading)
          _StudyLine(ja, kana, meaning),
        const Text('想一想：谁是学生？'),
        const ExpansionTile(
          title: Text('看阅读答案'),
          children: [Text('唯和莉娜都是学生。「リナも」说明莉娜也是。')],
        ),
      ]),
      const _Section('练一练', Icons.edit_note, [_LessonOneQuiz()]),
    ],
  );
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.icon, this.body);
  final String title;
  final IconData icon;
  final List<Widget> body;
  @override
  Widget build(BuildContext context) => Card(
    child: ExpansionTile(
      title: Text(title),
      leading: Icon(icon),
      childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: body,
    ),
  );
}

class _StudyLine extends StatelessWidget {
  const _StudyLine(
    this.ja,
    this.kana,
    this.meaning, {
    this.speaker,
    this.slow = false,
  });
  final String ja;
  final String kana;
  final String meaning;
  final String? speaker;
  final bool slow;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (speaker != null) Text(speaker!),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 6,
          children: [
            _Play(ja, label: ja),
            if (slow) _Play(ja, label: '慢速', rate: 0.75),
          ],
        ),
        if (ja != kana) Text(kana),
        Text(meaning),
      ],
    ),
  );
}

class _Play extends StatelessWidget {
  const _Play(this.ja, {required this.label, this.rate = 1});
  final String ja;
  final String label;
  final double rate;
  @override
  Widget build(BuildContext context) => TextButton.icon(
    icon: const Icon(Icons.volume_up_outlined, size: 18),
    label: Text(label),
    onPressed: () async {
      final result = await playLocalSpeech(ja, rate);
      if (!context.mounted || result == 'played' || result == 'stopped') return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('这段音频未能播放，请再点一次。')));
    },
  );
}

class _LessonOneQuiz extends StatefulWidget {
  const _LessonOneQuiz();
  @override
  State<_LessonOneQuiz> createState() => _LessonOneQuizState();
}

class _LessonOneQuizState extends State<_LessonOneQuiz> {
  int index = 0;
  int score = 0;
  int? answer;
  @override
  Widget build(BuildContext context) {
    if (index == l1Questions.length) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('答对 $score / ${l1Questions.length} 题'),
          TextButton(
            onPressed: () => setState(() {
              index = 0;
              score = 0;
              answer = null;
            }),
            child: const Text('再练一次'),
          ),
        ],
      );
    }
    final (prompt, audio, choices, correct, why) = l1Questions[index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('第 ${index + 1} / ${l1Questions.length} 题'),
        Text(prompt),
        if (audio != null)
          Wrap(
            children: [
              _Play(audio, label: '播放题目'),
              _Play(audio, label: '慢速播放', rate: 0.75),
            ],
          ),
        for (final (i, option) in choices.indexed)
          OutlinedButton(
            onPressed: answer == null
                ? () => setState(() {
                    answer = i;
                    if (i == correct) score++;
                  })
                : null,
            child: Text(option),
          ),
        if (answer != null) ...[
          Text(
            answer == correct ? '答对了。$why' : '正确答案：${choices[correct]}。$why',
          ),
          if (audio != null) Text('听力原句：$audio'),
          FilledButton(
            onPressed: () => setState(() {
              index++;
              answer = null;
            }),
            child: Text(index + 1 == l1Questions.length ? '看结果' : '下一题'),
          ),
        ],
      ],
    );
  }
}
