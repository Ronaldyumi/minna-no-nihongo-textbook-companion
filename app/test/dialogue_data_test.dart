import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/features/dialogue/dialogue_data.dart';

void main() {
  final source = File('assets/lessons/dialogues.v1.json').readAsStringSync();
  test('every scene has three turns and valid listen and reply answers', () {
    final scenes = parseDialogues(source);
    expect(scenes, hasLength(101));
    for (final scene in scenes) {
      expect(scene.lines.length, 3);
      for (final quiz in [scene.listen, scene.reply]) {
        expect(quiz.choices.length, 3);
        expect(quiz.choices[quiz.answer].hans, isNotEmpty);
      }
    }
    expect(scenes[2].lines[scenes[2].listenIndex].ja, contains('右'));
  });
  test('rejects broken dialogue index and duplicated choices', () {
    final sourceMap = jsonDecode(source) as Map<String, dynamic>;
    sourceMap['scenes'][0]['listenIndex'] = 10;
    expect(() => parseDialogues(jsonEncode(sourceMap)), throwsFormatException);
    final duplicate = jsonDecode(source) as Map<String, dynamic>;
    duplicate['scenes'][0]['reply']['choices'][1] =
        duplicate['scenes'][0]['reply']['choices'][0];
    expect(() => parseDialogues(jsonEncode(duplicate)), throwsFormatException);
  });
}
