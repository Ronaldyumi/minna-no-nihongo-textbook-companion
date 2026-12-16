import 'dart:math';

typedef KanaSymbol = ({String hiragana, String katakana, String reading});
typedef KanaRow = ({String label, List<KanaSymbol> symbols});
typedef KanaQuestion = ({KanaSymbol target, List<KanaSymbol> choices});

const _rows = [
  ('A', 'あいうえお', 'アイウエオ', 'a i u e o'),
  ('K', 'かきくけこ', 'カキクケコ', 'ka ki ku ke ko'),
  ('S', 'さしすせそ', 'サシスセソ', 'sa shi su se so'),
  ('T', 'たちつてと', 'タチツテト', 'ta chi tsu te to'),
  ('N', 'なにぬねの', 'ナニヌネノ', 'na ni nu ne no'),
  ('H', 'はひふへほ', 'ハヒフヘホ', 'ha hi fu he ho'),
  ('M', 'まみむめも', 'マミムメモ', 'ma mi mu me mo'),
  ('Y', 'やゆよ', 'ヤユヨ', 'ya yu yo'),
  ('R', 'らりるれろ', 'ラリルレロ', 'ra ri ru re ro'),
  ('W / N', 'わをん', 'ワヲン', 'wa wo n'),
];

final kanaRows = List<KanaRow>.unmodifiable([
  for (final (label, hiragana, katakana, readings) in _rows)
    (
      label: label,
      symbols: List<KanaSymbol>.unmodifiable([
        for (final (index, reading) in readings.split(' ').indexed)
          (
            hiragana: hiragana[index],
            katakana: katakana[index],
            reading: reading,
          ),
      ]),
    ),
]);

List<KanaQuestion> kanaPractice(int? row, Random random, {int limit = 10}) {
  if (limit < 1) throw ArgumentError.value(limit);
  final all = kanaRows.expand((row) => row.symbols).toList();
  final pool = (row == null ? [...all] : [...kanaRows[row].symbols])
    ..shuffle(random);
  return [
    for (final target in pool.take(limit))
      (
        target: target,
        choices: <KanaSymbol>[
          target,
          ...((all.where((symbol) => symbol != target).toList()
                ..shuffle(random))
              .take(3)),
        ]..shuffle(random),
      ),
  ];
}
