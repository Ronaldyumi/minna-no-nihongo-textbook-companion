import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../lessons/application/intro_lesson.dart' show LocalText;

typedef DialogueLine = ({String ja, String kana, LocalText meaning});
typedef DialogueQuiz = ({
  LocalText prompt,
  List<LocalText> choices,
  int answer,
  LocalText why,
});
typedef DialogueScene = ({
  LocalText title,
  List<DialogueLine> lines,
  int listenIndex,
  int replyIndex,
  DialogueQuiz listen,
  DialogueQuiz reply,
});

List<DialogueScene> parseDialogues(String source) {
  final data = jsonDecode(source) as Map<String, dynamic>;
  String string(Object? input) {
    if (input is! String || input.trim().isEmpty) {
      throw const FormatException('Missing dialogue text');
    }
    return input;
  }

  LocalText localized(dynamic input) =>
      (hans: string(input['hans']), hant: string(input['hant']));
  int index(dynamic input, int length) {
    if (input is! int || input < 0 || input >= length) {
      throw const FormatException('Invalid dialogue index');
    }
    return input;
  }

  DialogueQuiz quiz(dynamic input) {
    final choices = (input['choices'] as List)
        .map(localized)
        .toList(growable: false);
    if (choices.length != 3 ||
        choices.map((option) => option.hans).toSet().length != 3) {
      throw const FormatException('Invalid dialogue choices');
    }
    return (
      prompt: localized(input['prompt']),
      choices: choices,
      answer: index(input['answer'], choices.length),
      why: localized(input['why']),
    );
  }

  if (data['version'] != 1) {
    throw const FormatException('Unknown dialogue bundle');
  }
  string(data['source']);
  final scenes = data['scenes'] as List;
  if (scenes.isEmpty) {
    throw const FormatException('Empty dialogue bundle');
  }
  return List.unmodifiable(
    scenes.map((entry) {
      final lines = (entry['lines'] as List)
          .map<DialogueLine>(
            (item) => (
              ja: string(item['ja']),
              kana: string(item['kana']),
              meaning: localized(item['meaning']),
            ),
          )
          .toList(growable: false);
      return (
        title: localized(entry['title']),
        lines: lines,
        listenIndex: index(entry['listenIndex'], lines.length),
        replyIndex: index(entry['replyIndex'], lines.length),
        listen: quiz(entry['listen']),
        reply: quiz(entry['reply']),
      );
    }),
  );
}

final dialoguesProvider = FutureProvider<List<DialogueScene>>(
  (ref) async => parseDialogues(
    await rootBundle.loadString('assets/lessons/dialogues.v1.json'),
  ),
);
