import 'dart:ui' show Size;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/batch_e2_data.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/companion_app.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/book_page.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/edition_two_lesson.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/pdf_lesson_one_data.dart';

void main() {
  test(
    'Nine PDF lessons match vocabulary counts and include all four sections',
    () {
      const counts = [45, 36, 50, 53, 50, 38, 51, 44, 43];
      expect(editionTwoLessons.keys, Iterable<int>.generate(49, (i) => i + 2));
      for (final lesson in editionTwoLessons.values.where(
        (lesson) => lesson.number <= 10,
      )) {
        expect(lesson.words, hasLength(counts[lesson.number - 2]));
        expect(lesson.dialogue.length, greaterThanOrEqualTo(7));
        expect(lesson.patterns, isNotEmpty);
        expect(lesson.examples, isNotEmpty);
      }
    },
  );
  test('All five-lesson reviews draw 15 questions with distinct choices and fresh content', () {
    for (final end in [5, 10, 15, 20, 25, 30, 35, 40, 45, 50]) {
      final words = batchReviewWords(end);
      final first = buildWordQuestions(words, 15);
      final key = (first.map((q) => q.$1.$1).toList()..sort()).join('|');
      final next = buildWordQuestions(words, 15, last: key);
      expect(first, hasLength(15));
      expect((next.map((q) => q.$1.$1).toList()..sort()).join('|'), isNot(key));
      for (final q in first) {
        expect(q.$2.toSet(), hasLength(3));
        expect(q.$2, contains(q.$1.$3));
      }
    }
  });

  test(
    'PDF count audit for lessons 11 through 30 and separate volume gates',
    () {
      const main = [
        54,
        40,
        34,
        36,
        22,
        38,
        34,
        20,
        22,
        24,
        32,
        12,
        27,
        15,
        11,
        30,
        32,
        40,
        30,
        40,
      ];
      const extra = [
        7,
        11,
        8,
        5,
        6,
        16,
        4,
        9,
        9,
        5,
        6,
        12,
        7,
        4,
        6,
        21,
        22,
        9,
        17,
        15,
      ];
      for (var n = 11; n <= 30; n++) {
        final lesson = editionTwoLessons[n]!;
        expect(lesson.words, hasLength(main[n - 11]), reason: 'lesson $n');
        expect(lesson.extra, hasLength(extra[n - 11]), reason: 'lesson $n');
        expect(lesson.dialogue, isNotEmpty);
        expect(lesson.patterns, isNotEmpty);
        expect(lesson.examples, isNotEmpty);
      }
      expect(Textbook.secondI.reviewEnds, [5, 10, 15, 20, 25]);
      expect(Textbook.secondII.reviewEnds, [30, 35, 40, 45, 50]);
      expect(Textbook.secondI.hasStageReview, isTrue);
      expect(Textbook.secondII.hasStageReview, isTrue);
      expect(Textbook.thirdI.reviewEnds, isEmpty);
      expect(Textbook.thirdII.isAvailable(30), isFalse);
    },
  );
  test(
    'Stage review takes one question per lesson, not 25 from a single pool',
    () {
      final groups = [
        for (var i = 1; i <= 25; i++)
          [
            for (var j = 1; j <= 4; j++)
              ('J$i/$j', 'Kana$i/$j', 'Meaning$i/$j'),
          ],
      ];
      final words = groups.expand((x) => x).toList();
      final first = buildWordQuestions(words, 25, groups: groups);
      expect(first, hasLength(25));
      expect(first.map((q) => q.$1.$1.split('/').first), [
        for (var i = 1; i <= 25; i++) 'J$i',
      ]);
      final key = (first.map((q) => q.$1.$1).toList()..sort()).join('|');
      final next = buildWordQuestions(words, 25, groups: groups, last: key);
      expect((next.map((q) => q.$1.$1).toList()..sort()).join('|'), isNot(key));
    },
  );

  test('The twenty final lessons are available only in the correct edition and volume', () {
    const main = [
      26,
      43,
      31,
      31,
      38,
      28,
      40,
      24,
      33,
      45,
      33,
      41,
      21,
      25,
      20,
      16,
      27,
      14,
      22,
      24,
    ];
    const extra = [
      18,
      15,
      23,
      20,
      12,
      21,
      18,
      21,
      10,
      21,
      21,
      14,
      9,
      16,
      14,
      16,
      12,
      18,
      22,
      22,
    ];
    for (var n = 31; n <= 50; n++) {
      final lesson = editionTwoLessons[n]!;
      expect(lesson.number, n);
      expect(lesson.words, hasLength(main[n - 31]), reason: "Lesson $n");
      expect(lesson.extra, hasLength(extra[n - 31]), reason: "Lesson $n");
      expect(lesson.dialogue, isNotEmpty);
      expect(lesson.patterns, isNotEmpty);
      expect(lesson.examples, isNotEmpty);
      expect(Textbook.secondI.isAvailable(n), isFalse);
      expect(Textbook.secondII.isAvailable(n), isTrue);
      expect(Textbook.thirdII.isAvailable(n), isFalse);
    }
    expect(Textbook.secondII.neighbor(51), isNull);
  });
  testWidgets(
    'Every lesson uses a whole-dialogue control above the first utterance',
    (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const CompanionApp(),
        ),
      );
      final router = container.read(companionRouterProvider);
      for (final (path, line) in [
        ('/books/e2-i/1', pdfLessonOneDialogue.first.$2),
        ('/books/e2-i/2', editionTwoLessons[2]!.dialogue.first.$2),
        ('/books/e2-ii/50', editionTwoLessons[50]!.dialogue.first.$2),
      ]) {
        router.go(path);
        await tester.pumpAndSettle();
        final button = find.text('播放全部会话');
        final firstLine = find.text(line);
        expect(button, findsOneWidget);
        expect(firstLine, findsWidgets);
        expect(
          tester.getTopLeft(button).dy,
          lessThan(tester.getTopLeft(firstLine.first).dy),
        );
      }
      final heading = find.text('会话｜${editionTwoLessons[50]!.title}');
      await tester.tap(heading);
      await tester.pumpAndSettle();
      expect(find.text('播放全部会话'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'The last lesson, volume-II review and stage have separate entry points',
    (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const CompanionApp(),
        ),
      );
      final router = container.read(companionRouterProvider);
      router.go('/books/e2-ii/50');
      await tester.pumpAndSettle();
      expect(find.text('第 2 版 · 初级 II · 第 50 课'), findsOneWidget);
      expect(find.byType(EditionTwoLessonContent), findsOneWidget);
      expect(find.text('下一课'), findsNothing);
      await tester.tap(find.text('上一课'));
      await tester.pumpAndSettle();
      expect(find.text('第 2 版 · 初级 II · 第 49 课'), findsOneWidget);
      router.go('/books/e2-ii/review-50');
      await tester.pumpAndSettle();
      expect(find.text('第 46–50 课综合复习'), findsOneWidget);
      expect(find.text('第 1 / 15 题'), findsOneWidget);
      router.go('/books/e2-ii/stage-50');
      await tester.pumpAndSettle();
      expect(find.text('第 26–50 课阶段复习'), findsOneWidget);
      expect(find.text('第 1 / 25 题'), findsOneWidget);
      router.go('/books/e3-ii/50');
      await tester.pumpAndSettle();
      expect(find.text('课文尚未加入。'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Lesson 25 to 26 crosses the volume boundary and both review routes load',
    (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const CompanionApp(),
        ),
      );
      final router = container.read(companionRouterProvider);
      router.go('/books/e2-i/25');
      await tester.pumpAndSettle();
      await tester.tap(find.text('下一课'));
      await tester.pumpAndSettle();
      expect(find.text('第 2 版 · 初级 II · 第 26 课'), findsOneWidget);
      await tester.tap(find.text('上一课'));
      await tester.pumpAndSettle();
      expect(find.text('第 2 版 · 初级 I · 第 25 课'), findsOneWidget);
      router.go('/books/e2-i/stage-25');
      await tester.pumpAndSettle();
      expect(find.text('第 1–25 课阶段复习'), findsOneWidget);
      expect(find.text('第 1 / 25 题'), findsOneWidget);
      router.go('/books/e2-ii/review-30');
      await tester.pumpAndSettle();
      expect(find.text('第 26–30 课综合复习'), findsOneWidget);
      expect(find.text('第 1 / 15 题'), findsOneWidget);
      await tester.tap(find.text('课程目录'));
      await tester.pumpAndSettle();
      expect(find.text('第 30 课 · 可练'), findsOneWidget);
      expect(find.text('第 31 课 · 可练'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Second edition lesson links, collapsible dialogue and review stay isolated',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 800);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const CompanionApp(),
        ),
      );
      final router = container.read(companionRouterProvider);
      router.go('/books/e2-i/10');
      await tester.pumpAndSettle();
      expect(find.byType(EditionTwoLessonContent), findsOneWidget);
      expect(find.text('第 2 版 · 初级 I · 第 10 课'), findsOneWidget);
      final dialogue = find.text('会话｜${editionTwoLessons[10]!.title}');
      expect(dialogue, findsOneWidget);
      final line = find.text(editionTwoLessons[10]!.dialogue.first.$2);
      expect(line, findsOneWidget);
      await tester.tap(dialogue);
      await tester.pumpAndSettle();
      expect(line, findsNothing);
      router.go('/books/e2-i/review-10');
      await tester.pumpAndSettle();
      expect(find.text('第 6–10 课综合复习'), findsOneWidget);
      expect(find.text('第 1 / 15 题'), findsOneWidget);
      router.go('/books/e3-i/10');
      await tester.pumpAndSettle();
      expect(find.byType(EditionTwoLessonContent), findsNothing);
      expect(find.text('课文尚未加入。'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
