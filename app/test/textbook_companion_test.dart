import 'dart:ui' show Size;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/book_page.dart';
import 'package:minna_no_nihongo_learning_app/features/companion/companion_app.dart';

void main() {
  test('Four textbook identities stay distinct with 25 lessons each', () {
    expect(Textbook.values.map((b) => b.path).toSet(), hasLength(4));
    for (final b in Textbook.values) {
      expect(b.contains(b.first - 1), false);
      expect(b.contains(b.last), true);
      expect(b.contains(b.last + 1), false);
      expect(b.last - b.first + 1, 25);
    }
  });

  testWidgets(
    'Mobile companion navigates by edition and lesson, never to original courses',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 720);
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
      expect(find.text('《大家的日语》课堂伴学'), findsOneWidget);
      expect(find.textContaining('100'), findsNothing);
      await tester.tap(find.text('选择教材'));
      await tester.pumpAndSettle();
      expect(find.text('第 3 版 · 初级 II'), findsOneWidget);
      await tester.tap(find.text('第 3 版 · 初级 II'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('第 26 课'));
      await tester.pumpAndSettle();
      expect(find.text('第 3 版 · 初级 II · 第 26 课'), findsOneWidget);
      expect(find.text('上一课'), findsNothing);
      await tester.tap(find.text('下一课'));
      await tester.pumpAndSettle();
      expect(find.text('第 3 版 · 初级 II · 第 27 课'), findsOneWidget);
      expect(find.text('上一课'), findsOneWidget);
      await tester.tap(find.text('听力与会话'));
      await tester.pumpAndSettle();
      expect(find.textContaining('本课的听力练习尚未加入'), findsOneWidget);
      expect(tester.takeException(), isNull);
      container.read(companionRouterProvider).go('/books/e2-i/26');
      await tester.pumpAndSettle();
      expect(find.text('课号不在这本教材内'), findsOneWidget);
      container.read(companionRouterProvider).go('/courses');
      await tester.pumpAndSettle();
      expect(find.text('返回教材目录'), findsOneWidget);
    },
  );
}
