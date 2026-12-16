import '../../ancestor_navigation.dart';
import 'voice_menu.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../language.dart';
import '../lessons/application/intro_lesson.dart' show LocalText;
import 'dialogue_data.dart';
import 'speech_native.dart' if (dart.library.js_interop) 'speech_web.dart';

enum _Mode { listen, shadow, reply }

class DialoguePage extends ConsumerStatefulWidget {
  const DialoguePage({super.key, this.initialScene = 1, this.lessonId});
  final String? lessonId;
  final int initialScene;
  @override
  ConsumerState<DialoguePage> createState() => _DialoguePageState();
}

class _DialoguePageState extends ConsumerState<DialoguePage> {
  _Mode _mode = _Mode.listen;
  // Upper bound is checked against the actual bundled scene count once loaded.
  late int _scene = widget.initialScene > 0 ? widget.initialScene - 1 : 0;
  int _line = 0;
  int _speechRun = 0;
  int? _choice;
  bool _show = false;
  String? _audio;

  void _stop() {
    _speechRun++;
    stopLocalSpeech();
    _audio = null;
  }

  void _clear() {
    _stop();
    _line = 0;
    _choice = null;
    _show = false;
  }

  Future<void> _play(
    String sentence,
    double rate,
    int lineIndex,
    int sceneNumber,
  ) async {
    _stop();
    final id = _speechRun;
    setState(() => _audio = 'playing');
    final result = await playLocalSpeech(
      sentence,
      rate,
      scene: sceneNumber,
      line: lineIndex + 1,
    );
    if (mounted && id == _speechRun) {
      setState(() => _audio = result);
    }
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final traditional = Localizations.localeOf(context).scriptCode == 'Hant';
    String local(LocalText val) => traditional ? val.hant : val.hans;
    final data = ref.watch(dialoguesProvider);
    return Scaffold(
      appBar: AppBar(
        bottom: AncestorNavigation(
          inCourses: widget.lessonId != null,
          lessonId: widget.lessonId,
        ),
        title: Text(t.dialogueTitle),
        actions: const [VoiceMenu(), LanguageMenu()],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: data.when(
                loading: () => [const LinearProgressIndicator()],
                error: (_, _) => [
                  Text(t.catalogReadError),
                  TextButton(
                    onPressed: () => ref.invalidate(dialoguesProvider),
                    child: Text(t.catalogRetry),
                  ),
                ],
                data: (scenes) {
                  final sceneIndex = _scene < scenes.length ? _scene : 0;
                  final scene = scenes[sceneIndex];
                  final shadow = _mode == _Mode.shadow;
                  final listening = _mode == _Mode.listen;
                  final lineIndex = shadow
                      ? _line
                      : listening
                      ? scene.listenIndex
                      : scene.replyIndex;
                  final line = scene.lines[lineIndex];
                  final quiz = listening ? scene.listen : scene.reply;
                  final status = switch (_audio) {
                    'playing' => t.dialoguePlaying,
                    'unavailable' => t.dialogueUnavailable,
                    'error' => t.dialogueAudioError,
                    _ => null,
                  };
                  return [
                    DropdownButton<int>(
                      value: sceneIndex,
                      isExpanded: true,
                      onChanged: (index) {
                        if (index == null || index == _scene) return;
                        setState(() {
                          _scene = index;
                          _clear();
                        });
                      },
                      items: [
                        for (final (index, item) in scenes.indexed)
                          DropdownMenuItem(
                            value: index,
                            child: Text(local(item.title)),
                          ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final (index, label) in [
                          t.dialogueListen,
                          t.dialogueShadow,
                          t.dialogueReply,
                        ].indexed)
                          ChoiceChip(
                            label: Text(label),
                            selected: _mode.index == index,
                            onSelected: (_) {
                              if (_mode.index == index) return;
                              setState(() {
                                _mode = _Mode.values[index];
                                _clear();
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      shadow ? t.dialogueShadowHelp : local(quiz.prompt),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (shadow) Text('${_line + 1} / ${scene.lines.length}'),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        OutlinedButton.icon(
                          icon: const Icon(Icons.volume_up),
                          label: Text(t.dialogueNormal),
                          onPressed: () =>
                              _play(line.ja, 1, lineIndex, sceneIndex + 1),
                        ),
                        OutlinedButton(
                          onPressed: () =>
                              _play(line.ja, 0.75, lineIndex, sceneIndex + 1),
                          child: Text(t.dialogueSlow),
                        ),
                        if (_audio == 'playing')
                          TextButton(
                            onPressed: () => setState(_stop),
                            child: Text(t.dialogueStop),
                          ),
                      ],
                    ),
                    if (status != null)
                      Semantics(liveRegion: true, child: Text(status)),
                    if (listening || shadow)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          onPressed: () => setState(() => _show = !_show),
                          child: Text(
                            _show ? t.dialogueHide : t.dialogueReveal,
                          ),
                        ),
                      ),
                    if (_show || _mode == _Mode.reply)
                      Card(
                        child: ListTile(
                          title: Text(line.ja),
                          onTap: () =>
                              _play(line.ja, 1, lineIndex, sceneIndex + 1),
                          subtitle: Text(
                            '${line.kana}\n${local(line.meaning)}',
                          ),
                        ),
                      ),
                    if (shadow) ...[
                      Text(t.dialogueNoScore),
                      Wrap(
                        spacing: 8,
                        children: [
                          TextButton(
                            onPressed: _line == 0
                                ? null
                                : () => setState(() {
                                    _line--;
                                    _stop();
                                    _show = false;
                                  }),
                            child: Text(t.dialoguePrevious),
                          ),
                          FilledButton(
                            onPressed: _line == scene.lines.length - 1
                                ? null
                                : () => setState(() {
                                    _line++;
                                    _stop();
                                    _show = false;
                                  }),
                            child: Text(t.dialogueNext),
                          ),
                        ],
                      ),
                    ] else ...[
                      const SizedBox(height: 8),
                      for (final (index, choice) in quiz.choices.indexed)
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Semantics(
                            selected: _choice == index,
                            child: OutlinedButton(
                              onPressed: _choice != null
                                  ? null
                                  : () => setState(() => _choice = index),
                              child: Text(local(choice)),
                            ),
                          ),
                        ),
                      if (_choice != null) ...[
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            '${_choice == quiz.answer ? t.introCorrect : t.kanaCorrection} ${local(quiz.why)}',
                          ),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _choice = null),
                          child: Text(t.reviewAgain),
                        ),
                      ],
                    ],
                    const SizedBox(height: 12),
                    Text(
                      bundledDialoguePlayback
                          ? t.dialogueBundledNotice
                          : t.dialogueLocalNotice,
                    ),
                  ];
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
