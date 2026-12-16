import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/kana/kana_data.dart';

void main() {
  test('46 unique hiragana and katakana with standard reference readings', () {
    final symbols = kanaRows.expand((row) => row.symbols).toList();
    expect(symbols.length, 46);
    expect(symbols.map((s) => s.hiragana).toSet().length, 46);
    expect(symbols.map((s) => s.katakana).toSet().length, 46);
    expect(symbols.singleWhere((s) => s.hiragana == 'つ').katakana, 'ツ');
    expect(symbols.singleWhere((s) => s.katakana == 'シ').reading, 'shi');
    expect(symbols.singleWhere((s) => s.hiragana == 'を').reading, 'wo');
  });
  test('one-row quizzes are non-repeating and every question has one correct option', () {
    final questions = kanaPractice(7, Random(42));
    expect(questions.map((q) => q.target.reading).toSet(), {'ya', 'yu', 'yo'});
    for (final question in [
      ...questions,
      ...kanaPractice(null, Random(42), limit: 46),
    ]) {
      expect(question.choices.toSet(), hasLength(4));
      expect(
        question.choices.where((choice) => choice == question.target),
        hasLength(1),
      );
    }
  });
}
