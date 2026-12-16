import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'speech_native.dart' if (dart.library.js_interop) 'speech_web.dart';

/// A bundled study model, never a microphone input or pronunciation score.
class SpeakText extends StatefulWidget {
  const SpeakText(
    this.japanese, {
    super.key,
    this.style,
    this.accessibilityLabel,
  });
  final String japanese;
  final TextStyle? style;
  final String? accessibilityLabel;

  @override
  State<SpeakText> createState() => _SpeakTextState();
}

class _SpeakTextState extends State<SpeakText> {
  String? _status;
  int _token = 0;

  @override
  void dispose() {
    _token++;
    if (_status == 'playing') stopLocalSpeech();
    super.dispose();
  }

  Future<void> _play() async {
    final marker = ++_token;
    setState(() => _status = 'playing');
    final result = await playLocalSpeech(widget.japanese, 1);
    if (mounted && marker == _token) setState(() => _status = result);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (!bundledDialoguePlayback) {
      return Text(widget.japanese, style: widget.style);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: widget.accessibilityLabel,
          button: widget.accessibilityLabel == null ? null : true,
          excludeSemantics: widget.accessibilityLabel != null,
          onTap: widget.accessibilityLabel == null ? null : _play,
          child: TextButton.icon(
            onPressed: _play,
            icon: const Icon(Icons.volume_up_outlined),
            label: Text(widget.japanese, style: widget.style),
          ),
        ),
        if (_status == 'error' || _status == 'unavailable')
          Semantics(liveRegion: true, child: Text(t.dialogueAudioError)),
      ],
    );
  }
}
