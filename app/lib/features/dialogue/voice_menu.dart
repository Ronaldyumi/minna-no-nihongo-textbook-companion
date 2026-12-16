import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'speech_native.dart' if (dart.library.js_interop) 'speech_web.dart';

final _voiceOnThisDevice = ValueNotifier<String>('mei');

class VoiceMenu extends StatefulWidget {
  const VoiceMenu({super.key});
  @override
  State<VoiceMenu> createState() => _VoiceMenuState();
}

class _VoiceMenuState extends State<VoiceMenu> {
  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final value = await currentStudyVoice();
    if (mounted) _voiceOnThisDevice.value = value;
  }

  Future<void> _select(String choice) async {
    final saved = await setStudyVoice(choice);
    if (saved) {
      _voiceOnThisDevice.value = choice;
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.voiceSaveFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!bundledDialoguePlayback) return const SizedBox.shrink();
    final t = AppLocalizations.of(context)!;
    return ValueListenableBuilder(
      valueListenable: _voiceOnThisDevice,
      builder: (context, voice, _) => PopupMenuButton<String>(
        tooltip: t.voiceTitle,
        icon: const Icon(Icons.record_voice_over_outlined),
        onSelected: _select,
        itemBuilder: (_) => [
          CheckedPopupMenuItem(
            value: 'mei',
            checked: voice == 'mei',
            child: Text(t.voiceMei),
          ),
          CheckedPopupMenuItem(
            value: 'nitech',
            checked: voice == 'nitech',
            child: Text(t.voiceNitech),
          ),
        ],
      ),
    );
  }
}
