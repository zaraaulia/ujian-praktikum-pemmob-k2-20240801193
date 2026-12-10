import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';

/// Halaman 1: Splash / Onboarding
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.meeting_room, size: 96, color: cs.primary),
                const SizedBox(height: 16),
                Text(
                  l.appTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(l.welcomeSubtitle, textAlign: TextAlign.center),
                const SizedBox(height: 24),
                Text(AppConfig.studentName,
                    style: Theme.of(context).textTheme.titleMedium),
                Text('NIM: ${AppConfig.nim}'),
                Text('#${AppConfig.nim3} | ${AppConfig.category}'),
                const SizedBox(height: 32),
                FilledButton.icon(
                  key: const Key('enterPortalButton'),
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/home'),
                  icon: const Icon(Icons.login),
                  label: Text(l.enterPortal),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
