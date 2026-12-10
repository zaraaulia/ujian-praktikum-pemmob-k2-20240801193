import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config.dart';
import 'l10n/app_localizations.dart';
import 'pages/main_shell.dart';
import 'pages/splash_page.dart';
import 'providers/app_state.dart';
import 'services/api_service.dart';
import 'services/location_service.dart';
import 'services/storage_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(
        api: ApiService(),
        storage: FileBookingStorage(),
        locationService: const LocationService(),
      )..init(),
      child: const MyApp(),
    ),
  );
}

ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppConfig.seedColor, // Ganjil -> Oranye
      brightness: brightness,
    ),
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (c) => AppLocalizations.of(c)!.appTitle,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: state.themeMode,
      locale: state.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashPage(),
        '/home': (_) => const MainShell(),
      },
    );
  }
}
