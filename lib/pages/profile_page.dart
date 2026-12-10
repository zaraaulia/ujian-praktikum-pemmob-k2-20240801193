import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';

/// Halaman 5: Profil & Pengaturan
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final state = context.watch<AppState>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.studentIdentity,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(AppConfig.studentName),
                Text('NIM: ${AppConfig.nim}'),
                Text('${AppConfig.className} | ${AppConfig.category}'),
                Text(AppConfig.packageName),
              ],
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.bar_chart),
            title: Text(l.totalBooked),
            trailing: Text('${state.bookedCount}',
                style: Theme.of(context).textTheme.headlineSmall),
          ),
        ),
        const SizedBox(height: 8),
        Text(l.language, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: 'id', label: Text(l.indonesian)),
            ButtonSegment(value: 'en', label: Text(l.english)),
          ],
          selected: {state.locale.languageCode},
          onSelectionChanged: (s) => state.setLocale(Locale(s.first)),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          title: Text(l.darkMode),
          value: state.isDark,
          onChanged: state.setDarkMode,
        ),
      ],
    );
  }
}
