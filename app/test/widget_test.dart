import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:minna_no_nihongo_learning_app/app.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_database.dart';
import 'package:minna_no_nihongo_learning_app/features/courses/application/catalog_provider.dart';
import 'package:minna_no_nihongo_learning_app/language.dart';

const example = (
  courseId: 'synthetic',
  courseTitle: 'Synthetic course',
  levelId: 'level',
  levelTitle: 'Synthetic level',
  lessonId: 'synthetic-lesson',
  lessonTitle: 'Synthetic lesson',
  completed: true,
);

void main() {
  test('Chinese scripts and region-only locales resolve', () {
    expect(resolveLanguage([const Locale('zh', 'TW')]), traditional);
    expect(resolveLanguage([const Locale('zh', 'HK')]), traditional);
    expect(resolveLanguage([const Locale('zh', 'SG')]), simplified);
    expect(resolveLanguage([const Locale('en', 'US')]), simplified);
    expect(resolveLanguage([simplified]), simplified);
  });

  Future<void> launch(
    WidgetTester tester, {
    Locale locale = simplified,
    Future<List<CatalogEntry>> Function()? load,
  }) async {
    tester.binding.platformDispatcher.localesTestValue = [locale];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          catalogProvider.overrideWith(
            (ref) => load?.call() ?? Future.value(const []),
          ),
        ],
        child: const LearningApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Traditional Chinese regional locale is used on startup', (
    tester,
  ) async {
    await launch(tester, locale: const Locale('zh', 'TW'));
    expect(find.text('瀏覽課程'), findsOneWidget);
  });

  testWidgets('Empty catalog is explicit; navigation returns home', (
    tester,
  ) async {
    await launch(tester);
    await tester.tap(find.text('浏览课程'));
    await tester.pumpAndSettle();
    expect(find.text('还没有导入课程。'), findsOneWidget);
    expect(find.text('初级 I'), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('浏览课程'), findsOneWidget);
  });

  testWidgets('Changing language retains current catalog route', (
    tester,
  ) async {
    await launch(tester);
    await tester.tap(find.text('浏览课程'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('界面语言'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('繁體中文'));
    await tester.pumpAndSettle();
    expect(find.text('尚未匯入課程。'), findsOneWidget);
    await tester.tap(find.byTooltip('介面語言'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('简体中文'));
    await tester.pumpAndSettle();
    expect(find.text('还没有导入课程。'), findsOneWidget);
  });

  testWidgets('Catalog shows course, level, lesson and progress at 320px', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await launch(tester, load: () async => [example]);
    await tester.tap(find.text('浏览课程'));
    await tester.pumpAndSettle();
    expect(find.text('Synthetic course'), findsOneWidget);
    expect(find.text('Synthetic level'), findsOneWidget);
    expect(find.text('Synthetic lesson'), findsOneWidget);
    expect(find.text('已完成'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Loading and storage failure are not presented as an empty catalog',
    (tester) async {
      final initial = Completer<List<CatalogEntry>>();
      var attempts = 0;
      await launch(
        tester,
        load: () => attempts++ == 0 ? initial.future : Future.value([example]),
      );
      await tester.tap(find.text('浏览课程'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('正在读取课程…'), findsOneWidget);
      initial.completeError(UnsupportedError('Durable storage unavailable'));
      await tester.pumpAndSettle();
      expect(find.text('本地存储不可用，无法读取课程。'), findsOneWidget);
      expect(find.text('还没有导入课程。'), findsNothing);
      await tester.tap(find.text('重试'));
      await tester.pumpAndSettle();
      expect(find.text('Synthetic course'), findsOneWidget);
      expect(attempts, 2);
    },
  );

  testWidgets('A database read error has its own message', (tester) async {
    await launch(
      tester,
      load: () async => throw StateError('Unrecognized database'),
    );
    await tester.tap(find.text('浏览课程'));
    await tester.pumpAndSettle();
    expect(find.text('无法读取本地课程。'), findsOneWidget);
    expect(find.text('还没有导入课程。'), findsNothing);
  });
}
