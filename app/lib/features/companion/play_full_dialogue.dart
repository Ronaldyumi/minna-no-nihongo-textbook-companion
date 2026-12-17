import 'package:material_ui/material_ui.dart';

import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';

/// Plays the same bundled clips as the individual lines, in lesson order.
class PlayFullDialogue extends StatefulWidget {
  const PlayFullDialogue({required this.lines, super.key}) : words = false;
  const PlayFullDialogue.words({required this.lines, super.key}) : words = true;
  final Iterable<String> lines;
  final bool words;

  @override
  State<PlayFullDialogue> createState() => _PlayFullDialogueState();
}

class _PlayFullDialogueState extends State<PlayFullDialogue> {
  bool _playing = false;
  int _session = 0;

  Future<void> _toggle() async {
    final session = ++_session;
    if (_playing) {
      stopLocalSpeech();
      setState(() => _playing = false);
      return;
    }
    setState(() => _playing = true);
    var missed = 0;
    for (final line in widget.lines) {
      final result = await playLocalSpeech(line, 1);
      if (!mounted || session != _session) return;
      if (result == 'played') continue;
      if (widget.words && (result == 'unavailable' || result == 'error')) {
        missed++;
        continue;
      }
      if (result != 'stopped') {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('会话播放中断，请再试一次。')));
      }
      break;
    }
    if (missed > 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('有 $missed 个单词暂时无法朗读。')));
    }
    setState(() => _playing = false);
  }

  @override
  void dispose() {
    if (_playing) stopLocalSpeech();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: FilledButton.tonalIcon(
      onPressed: _toggle,
      icon: Icon(_playing ? Icons.stop : Icons.play_arrow),
      label: Text(
        _playing
            ? (widget.words ? '停止朗读' : '停止播放')
            : (widget.words ? '朗读全部单词' : '播放全部会话'),
      ),
    ),
  );
}
