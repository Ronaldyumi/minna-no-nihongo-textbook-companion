import '../../ancestor_navigation.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../language.dart';
import '../courses/application/catalog_provider.dart';
import '../lessons/application/intro_lesson.dart';
import 'backup_data.dart';
import 'backup_native.dart' if (dart.library.js_interop) 'backup_web.dart';

class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});
  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  final _input = TextEditingController();
  BackupData? _validated;
  String? _output, _notice;
  bool _busy = false;
  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _export(AppLocalizations t) async {
    setState(() {
      _busy = true;
      _notice = null;
    });
    try {
      final data = await withStudyDatabase(exportBackup);
      if (mounted) {
        setState(() => _output = encodeBackup(data));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _notice = t.catalogReadError);
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _openFile(AppLocalizations t) async {
    setState(() {
      _validated = null;
      _notice = null;
    });
    try {
      final text = await readBackupFile();
      if (!mounted || text.isEmpty) return;
      final data = parseBackup(text);
      setState(() {
        _input.text = text;
        _validated = data;
        _notice = null;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _notice = t.backupInvalid);
      }
    }
  }

  Future<void> _restore(BackupData data, AppLocalizations t) async {
    setState(() {
      _busy = true;
      _notice = null;
    });
    try {
      final result = await withStudyDatabase((db) => mergeBackup(db, data));
      if (!mounted) return;
      ref.invalidate(catalogProvider);
      ref.invalidate(dueReviewsProvider);
      for (final lesson in bundledLessons) {
        ref.invalidate(studyCompletionProvider(lesson.id));
      }
      setState(() {
        _validated = null;
        _notice =
            '${t.backupAdded}：${t.backupCompleted} ${result.lessons} · ${t.backupReviews} ${result.reviews}';
      });
    } catch (_) {
      if (mounted) {
        setState(() => _notice = t.backupFailed);
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        bottom: const AncestorNavigation(),
        title: Text(t.backupTitle),
        actions: const [LanguageMenu()],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(t.backupIntro),
              FilledButton(
                onPressed: _busy ? null : () => _export(t),
                child: Text(t.backupExport),
              ),
              if (_output case final output?) ...[
                SelectableText(output, maxLines: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        try {
                          await Clipboard.setData(ClipboardData(text: output));
                          if (mounted) {
                            setState(() => _notice = t.backupCopied);
                          }
                        } catch (_) {
                          if (mounted) {
                            setState(() => _notice = t.backupFailed);
                          }
                        }
                      },
                      child: Text(t.backupCopy),
                    ),
                    if (canDownloadBackup)
                      OutlinedButton(
                        onPressed: () => downloadBackup(output),
                        child: Text(t.backupDownload),
                      ),
                  ],
                ),
              ],
              const Divider(),
              if (canDownloadBackup)
                OutlinedButton(
                  onPressed: _busy ? null : () => _openFile(t),
                  child: Text(t.backupOpen),
                ),

              TextField(
                controller: _input,
                enabled: !_busy,
                maxLength: maxBackupLength,
                minLines: 3,
                maxLines: 5,
                decoration: InputDecoration(labelText: t.backupPaste),
                onChanged: (_) => setState(() {
                  _validated = null;
                  _notice = null;
                }),
              ),
              OutlinedButton(
                onPressed: _busy
                    ? null
                    : () {
                        try {
                          final data = parseBackup(_input.text);
                          setState(() {
                            _validated = data;
                            _notice = null;
                          });
                        } catch (_) {
                          setState(() {
                            _validated = null;
                            _notice = t.backupInvalid;
                          });
                        }
                      },
                child: Text(t.backupValidate),
              ),
              if (_validated case final data?) ...[
                Text(
                  '${t.backupPreview}：${t.backupCompleted} ${data.lessons.length} · ${t.backupReviews} ${data.reviews.length}',
                ),
                FilledButton(
                  onPressed: _busy ? null : () => _restore(data, t),
                  child: Text(t.backupRestore),
                ),
              ],
              if (_notice case final note?)
                Semantics(liveRegion: true, child: Text(note)),
            ],
          ),
        ),
      ),
    );
  }
}
