import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';

/// Direct links to parent pages, independent of browser history.
class AncestorNavigation extends StatelessWidget
    implements PreferredSizeWidget {
  const AncestorNavigation({super.key, this.inCourses = false, this.lessonId});

  final bool inCourses;
  final String? lessonId;

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!;
    final destinations = [
      (text.homeTitle, '/'),
      if (inCourses) (text.breadcrumbCourses, '/courses'),
      if (lessonId case final id?) (text.breadcrumbLesson, '/courses/$id'),
    ];
    return SizedBox(
      height: preferredSize.height,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              for (final (index, (label, location))
                  in destinations.indexed) ...[
                if (index > 0) const Icon(Icons.chevron_right, size: 16),
                TextButton(
                  onPressed: () => context.go(location),
                  child: Text(label),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
