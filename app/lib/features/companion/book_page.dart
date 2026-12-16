import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../dialogue/voice_menu.dart';
import 'lesson_one_view.dart';
import 'edition_two_lesson.dart';
import 'batch_e2_data.dart';

/// Book identity stays in every URL. The lesson number alone is not an ID.
enum Textbook {
  secondI('e2-i', '第 2 版 · 初级 I', 1),
  secondII('e2-ii', '第 2 版 · 初级 II', 26),
  thirdI('e3-i', '第 3 版 · 初级 I', 1),
  thirdII('e3-ii', '第 3 版 · 初级 II', 26);

  const Textbook(this.id, this.title, this.first);
  final String id;
  final String title;
  final int first;
  int get last => first + 24;
  String get path => '/books/$id';
  bool contains(int n) => n >= first && n <= last;
  bool get isSecond => this == secondI || this == secondII;
  bool isAvailable(int n) =>
      isSecond && contains(n) && (n == 1 || editionTwoLessons.containsKey(n));
  bool hasReview(int end, int count) =>
      List.generate(count, (i) => end - i).every(isAvailable);
  Iterable<int> get reviewEnds => Iterable.generate(
    5,
    (i) => first + 4 + 5 * i,
  ).where((end) => hasReview(end, 5));
  bool get hasStageReview => hasReview(last, 25);
  String? neighbor(int n) {
    if (contains(n)) return '$path/$n';
    if (this == secondI && secondII.isAvailable(n)) {
      return '${secondII.path}/$n';
    }
    if (this == secondII && secondI.isAvailable(n)) return '${secondI.path}/$n';
    return null;
  }
}

class BookPage extends StatelessWidget {
  const BookPage({super.key, this.book, this.lesson});
  final Textbook? book;
  final int? lesson;

  @override
  Widget build(BuildContext context) {
    final edition = book;
    final n = lesson;
    final active = edition == Textbook.secondI && n == 1;
    final batch = edition?.isSecond == true ? editionTwoLessons[n] : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(n == null ? '教材目录' : '第 $n 课'),
        actions: active || batch != null ? const [VoiceMenu()] : null,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  children: [
                    TextButton(
                      onPressed: () => context.go('/'),
                      child: const Text('首页'),
                    ),
                    if (edition != null)
                      TextButton(
                        onPressed: () => context.go('/books'),
                        child: const Text('教材目录'),
                      ),
                    if (edition != null && n != null)
                      TextButton(
                        onPressed: () => context.go(edition.path),
                        child: Text(edition.title),
                      ),
                  ],
                ),
                if (edition == null) ...[
                  Text(
                    '请选择和老师用书相同的版次与册别',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('第 2 版初级 I 和 II 的第 1–50 课均可练习。第 3 版暂为课号索引。'),
                  const SizedBox(height: 16),
                  for (final item in Textbook.values)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.menu_book_outlined),
                        title: Text(item.title),
                        subtitle: Text(
                          '第 ${item.first}–${item.last} 课 · ${item.isSecond ? '${Iterable.generate(25, (i) => item.first + i).where(item.isAvailable).length} 课可练' : '课号索引'}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.go(item.path),
                      ),
                    ),
                ] else if (n == null) ...[
                  Text(
                    edition.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('点课号打开配套页。标有“可练”的课已加入课文和练习。'),
                  const SizedBox(height: 12),
                  if (edition.isSecond)
                    Wrap(
                      children: [
                        for (final end in edition.reviewEnds)
                          TextButton(
                            onPressed: () =>
                                context.go('${edition.path}/review-$end'),
                            child: Text('第 ${end - 4}–$end 课综合复习'),
                          ),
                        if (edition.hasStageReview)
                          TextButton(
                            onPressed: () => context.go(
                              '${edition.path}/stage-${edition.last}',
                            ),
                            child: Text(
                              '第 ${edition.first}–${edition.last} 课阶段复习',
                            ),
                          ),
                      ],
                    ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = edition.first; i <= edition.last; i++)
                        OutlinedButton(
                          onPressed: () => context.go('${edition.path}/$i'),
                          child: Text(
                            edition.isAvailable(i) ? '第 $i 课 · 可练' : '第 $i 课',
                          ),
                        ),
                    ],
                  ),
                ] else ...[
                  Text(
                    '${edition.title} · 第 $n 课',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (edition.neighbor(n - 1) case final previous?)
                        TextButton(
                          onPressed: () => context.go(previous),
                          child: const Text('上一课'),
                        ),
                      if (edition.neighbor(n + 1) case final next?)
                        TextButton(
                          onPressed: () => context.go(next),
                          child: const Text('下一课'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (active)
                    const LessonOnePassage()
                  else if (batch != null)
                    EditionTwoLessonContent(lesson: batch)
                  else
                    const Text('课文尚未加入。'),
                  const SizedBox(height: 16),
                  if (edition.reviewEnds.contains(n))
                    OutlinedButton.icon(
                      onPressed: () => context.go('${edition.path}/review-$n'),
                      icon: const Icon(Icons.event_repeat),
                      label: Text('第 ${n - 4}–$n 课综合复习'),
                    ),
                  if (n == edition.last && edition.hasStageReview)
                    OutlinedButton.icon(
                      onPressed: () => context.go('${edition.path}/stage-$n'),
                      icon: const Icon(Icons.quiz_outlined),
                      label: Text('第 ${edition.first}–$n 课阶段复习'),
                    ),
                  if (active)
                    const LessonOneSections()
                  else if (batch == null)
                    for (final (title, detail, icon) in const [
                      (
                        '语法与词汇',
                        '待按这套教材核对课堂重点，再补原创讲解和例句。',
                        Icons.menu_book_outlined,
                      ),
                      ('听力与会话', '本课的听力练习尚未加入。', Icons.headphones_outlined),
                      (
                        '汉字与阅读',
                        '待核对本课范围，再编写配套阅读。',
                        Icons.auto_stories_outlined,
                      ),
                      ('练一练', '待补上针对本课的原创练习，不复制课本习题或答案。', Icons.edit_note),
                    ])
                      Card(
                        child: ExpansionTile(
                          leading: Icon(icon),
                          title: Text(title),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Text(detail),
                            ),
                          ],
                        ),
                      ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
