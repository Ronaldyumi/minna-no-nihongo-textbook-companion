import 'dart:js_interop';

@JS('mnnPlaySpeech')
external JSPromise<JSString> _play(
  JSString text,
  JSNumber rate,
  JSString? voice,
);

@JS('mnnGetStudyVoice')
external JSString _getVoice();

@JS('mnnSetStudyVoice')
external JSBoolean _setVoice(JSString voice);

Future<String> currentStudyVoice() async {
  try {
    return _getVoice().toDart;
  } catch (_) {
    return 'mei';
  }
}

Future<bool> setStudyVoice(String voice) async {
  try {
    return _setVoice(voice.toJS).toDart;
  } catch (_) {
    return false;
  }
}

@JS('mnnStopSpeech')
external void _stop();

Future<String> playLocalSpeech(
  String text,
  double rate, {
  int scene = 0,
  int line = 0,
  String? voice,
}) async {
  try {
    return (await _play(text.toJS, rate.toJS, voice?.toJS).toDart).toDart;
  } catch (_) {
    return 'error';
  }
}

void stopLocalSpeech() => _stop();

const bundledDialoguePlayback = true;
