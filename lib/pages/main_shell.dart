import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'summary_page.dart';

/// Kerangka halaman utama dengan Navigation Drawer (NIM Ganjil).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final state = context.watch<AppState>();
    final pages = const [HomePage(), SummaryPage(), ProfilePage()];

    Widget tile(IconData icon, String label, int i) => ListTile(
          leading: Icon(icon),
          title: Text(label),
          selected: _index == i,
          onTap: () {
            setState(() => _index = i);
            Navigator.pop(context);
          },
        );

    return Scaffold(
      // Ganjil: '#[3DigitNIM] | [Judul]'
      appBar: AppBar(
        title: Text('#${AppConfig.nim3} | ${l.appTitle}'),
        actions: [
          IconButton(
            tooltip: l.darkMode,
            icon: Icon(state.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: state.toggleTheme,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(AppConfig.studentName),
              accountEmail: Text('NIM ${AppConfig.nim}'),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person),
              ),
            ),
            tile(Icons.meeting_room, l.rooms, 0),
            tile(Icons.event_available, l.bookingSummary, 1),
            tile(Icons.settings, l.profile, 2),
          ],
        ),
      ),
      body: pages[_index],
    );
  }
}
