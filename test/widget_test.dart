import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:study_room_booking/l10n/app_localizations.dart';
import 'package:study_room_booking/pages/main_shell.dart';
import 'package:study_room_booking/pages/room_detail_page.dart';
import 'package:study_room_booking/providers/app_state.dart';

import 'helpers.dart';

Future<AppState> _state() async {
  final s = AppState(
    api: FakeApi(),
    storage: FakeStorage(),
    locationService: FakeLocation(),
  );
  await s.init();
  return s;
}

Widget _wrap(AppState s, Widget home) => ChangeNotifierProvider.value(
      value: s,
      child: MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

void main() {
  testWidgets('AppBar memuat format #193 | judul', (tester) async {
    final s = await _state();
    await tester.pumpWidget(_wrap(s, const MainShell()));
    await tester.pumpAndSettle();

    expect(find.text('#193 | Reservasi Ruang Diskusi'), findsOneWidget);
  });

  testWidgets('validasi nama pemesan tidak boleh kosong', (tester) async {
    final s = await _state();
    await tester.pumpWidget(_wrap(s, const RoomDetailPage(roomId: 1)));
    await tester.pumpAndSettle();

    expect(find.text('#193 | Reservasi Ruang Diskusi'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('bookButton')));
    await tester.tap(find.byKey(const Key('bookButton')));
    await tester.pump();

    expect(find.text('Masukkan nama pemesan'), findsOneWidget);
    expect(s.bookedCount, 0);
  });
}
