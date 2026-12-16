import 'dart:io';

import 'package:flutter/services.dart';

import 'speech_other_native.dart';

const _bridge = MethodChannel('mnn/offline_dialogue_audio');

bool get _otherNative =>
    Platform.isIOS || Platform.isMacOS || Platform.isWindows;

bool get bundledDialoguePlayback => Platform.isAndroid || _otherNative;

Future<String> playLocalSpeech(
  String text,
  double rate, {
  int scene = 0,
  int line = 0,
  String? voice,
}) async {
  if (_otherNative) {
    return playDesktopSpeech(
      text,
      rate,
      scene: scene,
      line: line,
      voice: voice,
    );
  }
  if (!Platform.isAndroid) return 'unavailable';
  try {
    return await _bridge.invokeMethod<String>('play', {
          'text': text,
          'scene': scene,
          'line': line,
          'rate': rate,
          'voice': voice,
        }) ??
        'error';
  } on PlatformException {
    return 'error';
  } on MissingPluginException {
    return 'unavailable';
  }
}

Future<String> currentStudyVoice() async {
  if (_otherNative) return desktopStudyVoice();
  if (!Platform.isAndroid) return 'mei';
  try {
    return await _bridge.invokeMethod<String>('getStudyVoice') ?? 'mei';
  } on PlatformException {
    return 'mei';
  } on MissingPluginException {
    return 'mei';
  }
}

Future<bool> setStudyVoice(String voice) async {
  if (_otherNative) return setDesktopStudyVoice(voice);
  if (!Platform.isAndroid) return false;
  try {
    return await _bridge.invokeMethod<bool>('setStudyVoice', voice) ?? false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}

Future<void> stopLocalSpeech() async {
  if (_otherNative) {
    stopDesktopSpeech();
    return;
  }
  if (!Platform.isAndroid) return;
  try {
    await _bridge.invokeMethod<void>('stop');
  } on PlatformException {
    // The player/engine can already be detached when the widget is disposed.
  } on MissingPluginException {
    // The player/engine can already be detached when the widget is disposed.
  }
}
