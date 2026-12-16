import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/dialogue/dialogue_data.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/intro_lesson.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/lesson_units.dart';

void main() {
  final units = parseLessonUnits(
    File('assets/lessons/lesson-units.v1.json').readAsStringSync(),
  );
  final scenes = parseDialogues(
    File('assets/lessons/dialogues.v1.json').readAsStringSync(),
  );
  final lessons = {
    for (final l in bundledLessons)
      l.id: IntroLesson.parse(
        File('assets/lessons/${l.asset}').readAsStringSync(),
        expectedId: l.id,
      ),
  };
  test('all bundled lessons contain three complete parts and objects has its own scene', () {
    expect(units.keys.toSet(), lessons.keys.toSet());
    expect(units['original-objects-02']!.scene, 7);
    for (final unit in units.values) {
      expect(
        unit.vocab.where((w) => RegExp(r'[一-龯]').hasMatch(w.ja)).length,
        greaterThanOrEqualTo(2),
      );
      expect(unit.reading.length, greaterThanOrEqualTo(2));
      expect(scenes[unit.scene - 1].lines, hasLength(3));
    }
  });
  test(
    'five-lesson reviews are scoped, balanced and never repeat the last draw',
    () {
      expect(chapterLessonIds(0), isEmpty);
      expect(chapterLessonIds(4), isEmpty);
      expect(chapterLessonIds(6), isEmpty);
      final completeChapters = bundledLessons.length ~/ lessonsPerChapter;
      expect(
        chapterLessonIds((completeChapters + 1) * lessonsPerChapter),
        isEmpty,
      );
      for (var i = 1; i <= completeChapters; i++) {
        final end = i * lessonsPerChapter;
        final ids = chapterLessonIds(end);
        final pool = buildReviewPool(ids, units, scenes, lessons);
        expect(pool, hasLength(40));
        final draws = ReviewDraws(Random(end));
        final scope = (end: end, stage: false);
        Set<String>? last;
        for (var i = 0; i < 100; i++) {
          final draw = draws.next(scope, pool);
          final idsInDraw = draw.map((q) => q.lesson).toSet();
          expect(idsInDraw, ids.toSet());
          expect(draw, hasLength(15));
          for (final id in ids) {
            expect(
              draw.where((q) => q.lesson == id).map((q) => q.skill).toSet(),
              ChapterSkill.values.toSet(),
            );
          }
          final key = draw
              .map((q) => '${q.lesson}:${q.skill}:${q.variant}')
              .toSet();
          expect(key, isNot(last));
          last = key;
          for (final q in draw) {
            final origin = pool.singleWhere(
              (p) =>
                  p.lesson == q.lesson &&
                  p.skill == q.skill &&
                  p.variant == q.variant,
            );
            expect(
              q.quiz.choices[q.quiz.answer],
              origin.quiz.choices[origin.quiz.answer],
            );
            expect(q.quiz.choices.map((c) => c.hans).toSet(), hasLength(3));
            expect(q.quiz.choices.map((c) => c.hant).toSet(), hasLength(3));
            expect(q.audio, origin.audio);
            for (final (i, c) in q.quiz.choices.indexed) {
              expect(
                q.spokenChoices[i],
                origin.spokenChoices[origin.quiz.choices.indexOf(c)],
              );
            }
          }
        }
        final fixed = ReviewDraws(_AlwaysZero());
        final first = fixed.next(scope, pool).map((q) => q.variant).toList();
        final second = fixed.next(scope, pool).map((q) => q.variant).toList();
        expect(first, isNot(second));
      }
    },
  );
  test(
    'each stage contains its own 25 lessons, with one question per lesson',
    () {
      expect(chapterLessonIds(5, stage: true), isEmpty);
      expect(chapterLessonIds(24, stage: true), isEmpty);
      expect(chapterLessonIds(30, stage: true), isEmpty);
      final completeStages = bundledLessons.length ~/ lessonsPerStage;
      expect(
        chapterLessonIds((completeStages + 1) * lessonsPerStage, stage: true),
        isEmpty,
      );
      final earlierStages = <String>{};
      final draws = ReviewDraws(Random(25));
      for (var i = 1; i <= completeStages; i++) {
        final end = i * lessonsPerStage;
        final ids = chapterLessonIds(end, stage: true);
        expect(
          ids,
          orderedEquals(
            bundledLessons
                .skip(end - lessonsPerStage)
                .take(lessonsPerStage)
                .map((lesson) => lesson.id),
          ),
        );
        expect(earlierStages.intersection(ids.toSet()), isEmpty);
        earlierStages.addAll(ids);
        expect(chapterLessonIds(end), orderedEquals(ids.skip(20)));
        final pool = buildReviewPool(ids, units, scenes, lessons);
        expect(pool, hasLength(200));
        final scope = (end: end, stage: true);
        final sets = <String>{};
        for (var i = 0; i < 40; i++) {
          final draw = draws.next(scope, pool);
          expect(draw, hasLength(25));
          expect(draw.map((q) => q.lesson).toSet(), ids.toSet());
          for (final skill in ChapterSkill.values) {
            expect(
              draw.where((q) => q.skill == skill).length,
              inInclusiveRange(8, 9),
            );
          }
          final idsAndQuestions =
              draw.map((q) => '${q.lesson}:${q.skill}:${q.variant}').toList()
                ..sort();
          expect(sets.add(idsAndQuestions.join()), isTrue);
        }
      }
    },
  );
}

class _AlwaysZero implements Random {
  @override
  int nextInt(int max) => 0;
  @override
  bool nextBool() => false;
  @override
  double nextDouble() => 0;
}
