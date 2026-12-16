import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/reference/word_listening_quiz.dart';

void main() {
  test('makes five unique target words with three unique, non-homophone distractor choices', () {
    final rows = [
      ['本', 'ほん'],
      ['日本語', 'にほんご'],
      ['これ', 'これ'],
      ['先生', 'せんせい'],
      ['学生', 'がくせい'],
      ['水', 'みず'],
      ['端', 'はし'],
      ['橋', 'はし'],
      ['お茶', 'おちゃ'],
    ];
    final byWord = {for (final row in rows) row.first: row.last};
    final set = makeListeningSet(rows, Random(17));
    expect(set, hasLength(5));
    expect(set.map((q) => q.choices[q.answer]).toSet(), hasLength(5));
    for (final q in set) {
      expect(q.choices.toSet(), hasLength(3));
      for (final (i, choice) in q.choices.indexed) {
        if (i != q.answer) expect(byWord[choice], isNot(q.kana));
      }
    }
  });
}
