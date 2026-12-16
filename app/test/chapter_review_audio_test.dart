import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/lesson_units.dart';

void main() {
  test('review distinguishes Japanese speech from Chinese choices and reads particle へ as e', () {
    expect(reviewJapaneseAudioKey('へ', const []), 'え');
    expect(reviewJapaneseAudioKey('は', const []), 'わ');
    expect(reviewJapaneseAudioKey('を', const []), 'を');
    expect(reviewJapaneseAudioKey('わたしはミナです。', const []), 'わたしはミナです。');
    expect(reviewJapaneseAudioKey('本', const ['本']), '本');
    expect(reviewJapaneseAudioKey('一百日元', const ['本']), isNull);
  });
}
