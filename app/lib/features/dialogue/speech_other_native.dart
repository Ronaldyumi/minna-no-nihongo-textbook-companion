import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

const _assetPrefix = 'web/mnn_audio/';
final _cache = AudioCache(prefix: '');
final _clipPattern = RegExp(
  r'^(?:scene-[0-9]+-line-[1-3]|study-[0-9a-f]{16}|kana-[a-z]{1,3})\.mp3$',
);
Future<Map<String, dynamic>>? _clipIndex;
_Playback? _active;
AppLifecycleListener? _lifecycle;
String? _currentVoice;
int _request = 0;

class _Playback {
  final AudioPlayer player = AudioPlayer()..audioCache = _cache;
  final result = Completer<String>();

  void finish(String status) {
    if (!result.isCompleted) result.complete(status);
  }
}

Future<Map<String, dynamic>> _loadClips() async {
  return jsonDecode(
    await rootBundle.loadString('${_assetPrefix}study_audio_index.json'),
  ) as Map<String, dynamic>;
}

Future<File> _voiceFile() async {
  final directory = await getApplicationSupportDirectory();
  return File('${directory.path}${Platform.pathSeparator}mnn-study-voice.txt');
}

Future<String> desktopStudyVoice() async {
  if (_currentVoice case final String voice) return voice;
  try {
    final file = await _voiceFile();
    final voice = (await file.readAsString()).trim();
    return _currentVoice = voice == 'nitech' ? 'nitech' : 'mei';
  } catch (_) {
    return _currentVoice = 'mei';
  }
}

Future<bool> setDesktopStudyVoice(String voice) async {
  if (voice != 'mei' && voice != 'nitech') return false;
  try {
    final file = await _voiceFile();
    await file.parent.create(recursive: true);
    await file.writeAsString(voice, flush: true);
    _currentVoice = voice;
    return true;
  } catch (_) {
    return false;
  }
}

void stopDesktopSpeech() {
  _request++;
  _active?.finish('stopped');
}

Future<String> playDesktopSpeech(
  String text,
  double rate, {
  required int scene,
  required int line,
  String? voice,
}) async {
  if (rate != 1 && rate != .75) return 'unavailable';
  stopDesktopSpeech();
  final request = _request;
  try {
    final clip = scene > 0 && line >= 1 && line <= 3
        ? 'scene-$scene-line-$line.mp3'
        : (await (_clipIndex ??= _loadClips()))[text];
    if (clip is! String || !_clipPattern.hasMatch(clip)) return 'unavailable';
    final selectedVoice = voice ?? await desktopStudyVoice();
    final file = '${selectedVoice == 'nitech' ? 'v2-' : ''}$clip';
    _lifecycle ??= AppLifecycleListener(
      onHide: stopDesktopSpeech,
      onPause: stopDesktopSpeech,
    );
    if (request != _request) return 'stopped';
    final playback = _Playback();
    _active = playback;
    final subscription = playback.player.onPlayerComplete.listen(
      (_) => playback.finish('played'),
      onError: (Object _) => playback.finish('error'),
    );
    try {
      await playback.player.setSource(AssetSource('$_assetPrefix$file'));
      if (!playback.result.isCompleted) {
        await playback.player.setPlaybackRate(rate);
      }
      if (!playback.result.isCompleted) await playback.player.resume();
      return await playback.result.future.timeout(
        const Duration(seconds: 45),
        onTimeout: () => 'error',
      );
    } finally {
      if (identical(_active, playback)) _active = null;
      await subscription.cancel();
      await playback.player.dispose();
    }
  } catch (_) {
    return 'error';
  }
}
