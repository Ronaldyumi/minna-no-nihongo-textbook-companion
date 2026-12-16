import 'dart:ui' show Size;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show OutlinedButton;
import 'package:minna_no_nihongo_learning_app/features/companion/companion_app.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/lesson_one_data.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/lesson_one_view.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/pdf_lesson_one_data.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/pdf_lesson_one_vocabulary.dart';

void main() {
  test('PDF vocabulary keeps all numbered entries, supplements and grouped variants', () {
    expect(pdfLessonOneMainWords, hasLength(32));
    expect(pdfLessonOneExtraWords, hasLength(18));
    expect(pdfLessonOneMainWords.first.$1, 'わたし');
    expect(pdfLessonOneMainWords.last.$1, '〜から来ました。');
    expect(pdfLessonOneExtraWords.last.$1, '神戸病院');
    expect(pdfLessonOneWordVariants.map((e) => e.$1), [4, 22, 24, 30]);
  });

  test('Lesson one has two listening questions', () {
    expect(l1Questions.where((item) => item.$2 != null), hasLength(2));
    expect(
      l1Questions.map((item) => item.$4),
      everyElement(inInclusiveRange(0, 2)),
    );
  });

  testWidgets(
    'First lesson links to the original practice, grades, and stays edition-specific',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 760);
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
      await tester.pumpAndSettle();
      await tester.tap(find.text('直接打开第 1 课'));
      await tester.pumpAndSettle();
      expect(find.text('第 2 版 · 初级 I · 第 1 课'), findsOneWidget);
      expect(find.byType(LessonOnePassage), findsOneWidget);
      expect(find.text('课文｜初次见面'), findsOneWidget);
      expect(find.text(pdfLessonOneDialogue[2].$2), findsOneWidget);
      final dialogueHeader = find.text('会话｜初めまして');
      expect(dialogueHeader, findsOneWidget);
      await tester.tap(dialogueHeader);
      await tester.pumpAndSettle();
      expect(find.text(pdfLessonOneDialogue[2].$2), findsNothing);
      expect(find.text('文型（4 条）'), findsOneWidget);
      await tester.tap(dialogueHeader);
      await tester.pumpAndSettle();
      expect(find.text(pdfLessonOneDialogue[2].$2), findsOneWidget);

      expect(find.textContaining('你提供的 PDF'), findsOneWidget);
      expect(find.text(l1Dialogue.first.$2), findsNothing);
      final vocab = find.text('本课词汇（50 条）');
      expect(vocab, findsOneWidget);
      await tester.tap(vocab);
      await tester.pumpAndSettle();
      final extra = find.text('补充词汇（18 条）');
      expect(find.text('主词汇（32 条）'), findsOneWidget);
      await tester.tap(extra);
      await tester.pumpAndSettle();
      expect(find.text('アメリカ'), findsOneWidget);
      await tester.tap(extra);
      await tester.pumpAndSettle();
      await tester.tap(vocab);
      await tester.pumpAndSettle();

      expect(find.text('出版社免费听力（联网）'), findsNothing);
      expect(find.text('打开出版社页面（联网）'), findsNothing);

      Future<void> tapText(String text, {bool quizOption = false}) async {
        final label = find.text(text);
        final f = quizOption
            ? find.descendant(of: find.byType(OutlinedButton), matching: label)
            : label;
        if (f.evaluate().isEmpty) await tester.scrollUntilVisible(f, 220);
        await tester.ensureVisible(f);
        await tester.pumpAndSettle();
        await tester.tap(f);
        await tester.pumpAndSettle();
      }

      await tapText('练一练');
      expect(find.text('播放题目'), findsOneWidget);
      expect(find.textContaining('听力原句：'), findsNothing);
      for (final (i, question) in l1Questions.indexed) {
        await tapText(question.$3[i == 0 ? 0 : question.$4], quizOption: true);
        if (i == 0) expect(find.textContaining('正确答案：公司职员'), findsOneWidget);
        await tapText(i + 1 == l1Questions.length ? '看结果' : '下一题');
      }
      expect(find.text('答对 4 / 5 题'), findsOneWidget);
      await tapText('再练一次');
      expect(find.text('第 1 / 5 题'), findsOneWidget);
      expect(tester.takeException(), isNull);

      container.read(companionRouterProvider).go('/books/e3-i/1');
      await tester.pumpAndSettle();
      expect(find.byType(LessonOneSections), findsNothing);
      expect(find.text('课文尚未加入。'), findsOneWidget);
    },
  );
}
