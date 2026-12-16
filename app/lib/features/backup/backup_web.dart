import 'dart:js_interop';

const canDownloadBackup = true;
@JS('mnnDownloadBackup')
external void _download(JSString data);
void downloadBackup(String data) => _download(data.toJS);
@JS('mnnReadBackup')
external JSPromise<JSString> _read();
Future<String> readBackupFile() async => (await _read().toDart).toDart;
