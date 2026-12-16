import 'package:material_ui/material_ui.dart';

import '../dialogue/speech_native.dart'
    if (dart.library.js_interop) '../dialogue/speech_web.dart';

/// Plays the same bundled clips as the individual lines, in lesson order.
class PlayFullDialogue extends StatefulWidget {
  const PlayFullDialogue({required this.lines, super.key});
  final Iterable<String> lines;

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
    for (final line in widget.lines) {
      final result = await playLocalSpeech(line, 1);
      if (!mounted || session != _session) return;
      if (result == 'played') continue;
      if (result != 'stopped') {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('会话播放中断，请再试一次。')));
      }
      break;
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
      label: Text(_playing ? '停止播放' : '播放全部会话'),
    ),
  );
}
