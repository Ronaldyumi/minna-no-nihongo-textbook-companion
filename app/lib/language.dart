import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';

const simplified = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
const traditional = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');

Locale resolveLanguage(List<Locale>? locales) {
  for (final locale in locales ?? const <Locale>[]) {
    if (locale.languageCode != 'zh') continue;
    if (locale.scriptCode == 'Hant') return traditional;
    if (locale.scriptCode == 'Hans') return simplified;
    if (const {'TW', 'HK', 'MO'}.contains(locale.countryCode)) {
      return traditional;
    }
    return simplified;
  }
  return simplified;
}

final languageProvider = NotifierProvider<AppLanguage, Locale?>(
  AppLanguage.new,
);

class AppLanguage extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  void select(Locale locale) => state = locale;
}

class LanguageMenu extends ConsumerWidget {
  const LanguageMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    return PopupMenuButton<Locale>(
      tooltip: strings.language,
      icon: const Icon(Icons.translate),
      onSelected: ref.read(languageProvider.notifier).select,
      itemBuilder: (context) => const [
        PopupMenuItem(value: simplified, child: Text('简体中文')),
        PopupMenuItem(value: traditional, child: Text('繁體中文')),
      ],
    );
  }
}
