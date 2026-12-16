import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dialogue/dialogue_data.dart';
import 'intro_lesson.dart';

typedef UnitWord = ({String ja, String kana, LocalText meaning});
typedef LessonUnit = ({
  int scene,
  List<UnitWord> vocab,
  List<String> reading,
  LocalText translation,
  DialogueQuiz readingQuiz,
  LocalText grammar,
  LocalText listening,
  int grammarQuestion,
});

Map<String, LessonUnit> parseLessonUnits(String raw) {
  final bundle = jsonDecode(raw) as Map<String, dynamic>;
  if (bundle['version'] != 1) {
    throw const FormatException('Invalid unit version');
  }
  String text(Object? value) {
    if (value is! String || value.trim().isEmpty) {
      throw const FormatException('Missing unit text');
    }
    return value;
  }

  LocalText local(dynamic value) =>
      (hans: text(value['hans']), hant: text(value['hant']));
  final units = <String, LessonUnit>{};
  for (final MapEntry(:key, :value)
      in (bundle['units'] as Map<String, dynamic>).entries) {
    final scene = value['scene'] as int;
    final grammarQuestion = value['grammarQuestion'] as int;
    final words = (value['vocab'] as List)
        .map<UnitWord>(
          (item) => (
            ja: text(item['ja']),
            kana: text(item['kana']),
            meaning: local(item['meaning']),
          ),
        )
        .toList(growable: false);
    final passage = (value['reading'] as List)
        .map(text)
        .toList(growable: false);
    final read = value['readingQuiz'];
    final choices = (read['choices'] as List)
        .map(local)
        .toList(growable: false);
    final answer = read['answer'] as int;
    if (scene < 1 ||
        words.length < 3 ||
        words.map((w) => w.ja).toSet().length != words.length ||
        passage.length < 2 ||
        choices.length != 3 ||
        choices.map((w) => w.hans).toSet().length != 3 ||
        choices.map((w) => w.hant).toSet().length != 3 ||
        answer < 0 ||
        answer >= choices.length ||
        grammarQuestion < 0 ||
        grammarQuestion > 2) {
      throw const FormatException('Invalid unit coverage');
    }
    units[key] = (
      scene: scene,
      vocab: words,
      reading: passage,
      translation: local(value['translation']),
      readingQuiz: (
        prompt: local(read['prompt']),
        choices: choices,
        answer: answer,
        why: local(read['why']),
      ),
      grammar: local(value['grammar']),
      listening: local(value['listening']),
      grammarQuestion: grammarQuestion,
    );
  }
  if (units.length != bundledLessons.length ||
      bundledLessons.any((lesson) => !units.containsKey(lesson.id))) {
    throw const FormatException('Missing lesson section');
  }
  return Map.unmodifiable(units);
}

final lessonUnitsProvider = FutureProvider<Map<String, LessonUnit>>((
  ref,
) async {
  final units = parseLessonUnits(
    await rootBundle.loadString('assets/lessons/lesson-units.v1.json'),
  );
  final scenes = await ref.watch(dialoguesProvider.future);
  if (units.values.any((unit) => unit.scene > scenes.length)) {
    throw const FormatException('Missing lesson dialogue');
  }
  return units;
});

const lessonsPerChapter = 5;
const lessonsPerStage = 25;

List<String> chapterLessonIds(int end, {bool stage = false}) {
  final span = stage ? lessonsPerStage : lessonsPerChapter;
  if (end < span || end % span != 0 || end > bundledLessons.length) {
    return const [];
  }
  return List.unmodifiable(
    bundledLessons.sublist(end - span, end).map((lesson) => lesson.id),
  );
}

enum ChapterSkill { reading, listening, grammar }

typedef ReviewScope = ({int end, bool stage});
typedef ChapterQuestion = ({
  String lesson,
  ChapterSkill skill,
  int variant,
  List<String> passage,
  String? audio,
  DialogueQuiz quiz,
  List<String?> spokenChoices,
  List<String> reviewWords,
});

typedef _QuestionId = ({String lesson, ChapterSkill skill, int variant});
_QuestionId _id(ChapterQuestion question) =>
    (lesson: question.lesson, skill: question.skill, variant: question.variant);

/// Maintains only the previous draw per review in this app session, not grades.
class ReviewDraws {
  ReviewDraws([Random? random]) : _random = random ?? Random();

  final Random _random;
  final _last = <ReviewScope, Set<_QuestionId>>{};

  ChapterQuestion _shuffleChoices(ChapterQuestion q) {
    final order = [0, 1, 2]..shuffle(_random);
    return (
      lesson: q.lesson,
      skill: q.skill,
      variant: q.variant,
      passage: q.passage,
      audio: q.audio,
      reviewWords: q.reviewWords,
      spokenChoices: [for (final i in order) q.spokenChoices[i]],
      quiz: (
        prompt: q.quiz.prompt,
        choices: [for (final i in order) q.quiz.choices[i]],
        answer: order.indexOf(q.quiz.answer),
        why: q.quiz.why,
      ),
    );
  }

  List<ChapterQuestion> next(ReviewScope scope, List<ChapterQuestion> pool) {
    final groups = <String, Map<ChapterSkill, List<ChapterQuestion>>>{};
    for (final q in pool) {
      (groups.putIfAbsent(q.lesson, () => {}).putIfAbsent(q.skill, () => []))
          .add(q);
    }

    final skills = [...ChapterSkill.values]..shuffle(_random);
    final assignments = [
      for (var i = 0; i < groups.length; i++) skills[i % skills.length],
    ]..shuffle(_random);
    final picked = <ChapterQuestion>[];
    final eligible = <List<ChapterQuestion>>[];
    for (final (i, group) in groups.values.indexed) {
      for (final skill
          in scope.stage ? [assignments[i]] : ChapterSkill.values) {
        final variants = group[skill]!;
        eligible.add(variants);
        picked.add(variants[_random.nextInt(variants.length)]);
      }
    }
    final previous = _last[scope];
    if (previous != null && picked.every((q) => previous.contains(_id(q)))) {
      // Change a real question even if the PRNG happened to draw the same set.
      final i = _random.nextInt(picked.length);
      final other = eligible[i].where((q) => _id(q) != _id(picked[i])).toList();
      picked[i] = other[_random.nextInt(other.length)];
    }
    _last[scope] = picked.map(_id).toSet();
    picked.shuffle(_random);
    return List.unmodifiable(picked.map(_shuffleChoices));
  }
}

final reviewDrawsProvider = Provider<ReviewDraws>((ref) => ReviewDraws());

/// Only Japanese options get a play control. Particles は and へ use wa/e.
String? reviewJapaneseAudioKey(String choice, Iterable<String> lessonWords) {
  if (choice == 'へ') return 'え';
  if (choice == 'は') return 'わ';
  if (RegExp(r'[ぁ-ゖァ-ヺ]').hasMatch(choice) || lessonWords.contains(choice)) {
    return choice;
  }
  return null;
}

DialogueQuiz _meaningQuiz(
  LocalText prompt,
  LocalText answer,
  List<LocalText> others,
) => (
  prompt: prompt,
  choices: [answer, ...others.take(2)],
  answer: 0,
  why: answer,
);

List<ChapterQuestion> buildReviewPool(
  List<String> ids,
  Map<String, LessonUnit> units,
  List<DialogueScene> scenes,
  Map<String, IntroLesson> lessons,
) {
  if (ids.length != lessonsPerChapter && ids.length != lessonsPerStage) {
    throw const FormatException('Incomplete review scope');
  }
  return [
    for (final (i, id) in ids.indexed)
      ..._reviewQuestions(
        id,
        units[id]!,
        scenes[units[id]!.scene - 1],
        lessons[id]!,
        [
          for (var j = 1; j < ids.length; j++)
            units[ids[(i + j) % ids.length]]!.translation,
        ],
      ),
  ];
}

List<ChapterQuestion> _reviewQuestions(
  String id,
  LessonUnit unit,
  DialogueScene scene,
  IntroLesson lesson,
  List<LocalText> otherPassages,
) {
  final words = unit.vocab.map((word) => word.ja).toList(growable: false);
  const noSpokenChoices = <String?>[null, null, null];
  const readingPrompt = (hans: '哪项符合短文的意思？', hant: '哪項符合短文的意思？');
  const listeningPrompt = (hans: '你听到的这句话是什么意思？', hant: '你聽到的這句話是什麼意思？');
  final passageOptions = otherPassages
      .where((text) => text.hans != unit.translation.hans)
      .toSet()
      .toList();
  return [
    for (final (variant, quiz) in [
      unit.readingQuiz,
      _meaningQuiz(readingPrompt, unit.translation, passageOptions),
    ].indexed)
      (
        lesson: id,
        skill: ChapterSkill.reading,
        variant: variant,
        passage: unit.reading,
        audio: null,
        quiz: quiz,
        spokenChoices: noSpokenChoices,
        reviewWords: words,
      ),
    for (final (i, line) in scene.lines.indexed)
      (
        lesson: id,
        skill: ChapterSkill.listening,
        variant: i,
        passage: const <String>[],
        audio: line.ja,
        quiz: i == scene.listenIndex
            ? scene.listen
            : _meaningQuiz(listeningPrompt, line.meaning, [
                for (final (j, other) in scene.lines.indexed)
                  if (i != j) other.meaning,
              ]),
        spokenChoices: noSpokenChoices,
        reviewWords: words,
      ),
    for (final (i, grammar) in lesson.questions.indexed)
      (
        lesson: id,
        skill: ChapterSkill.grammar,
        variant: i,
        passage: const <String>[],
        audio: null,
        spokenChoices: grammar.choices
            .map((choice) => reviewJapaneseAudioKey(choice, words))
            .toList(growable: false),
        reviewWords: words,
        quiz: (
          prompt: grammar.prompt,
          choices: grammar.choices
              .map((s) => (hans: s, hant: s))
              .toList(growable: false),
          answer: grammar.answer,
          why: grammar.explanation,
        ),
      ),
  ];
}

final chapterReviewProvider =
    FutureProvider.family<List<ChapterQuestion>, ReviewScope>((
      ref,
      scope,
    ) async {
      final ids = chapterLessonIds(scope.end, stage: scope.stage);
      final unitsFuture = ref.watch(lessonUnitsProvider.future);
      final scenesFuture = ref.watch(dialoguesProvider.future);
      final byId = {
        for (final id in ids) id: ref.watch(bundledLessonProvider(id).future),
      };
      final units = await unitsFuture;
      final scenes = await scenesFuture;
      final lessons = {
        for (final entry in byId.entries) entry.key: await entry.value,
      };
      return buildReviewPool(ids, units, scenes, lessons);
    });
