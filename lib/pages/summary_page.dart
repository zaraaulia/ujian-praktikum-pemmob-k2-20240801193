import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';

/// Halaman 4: Ringkasan Reservasi Aktif
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Consumer<AppState>(
      builder: (context, state, _) {
        final booked = state.bookedRooms;
        return Column(
          children: [
            if (state.loading) const LinearProgressIndicator(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('${l.bookedRooms}: ${booked.length}',
                    style: Theme.of(context).textTheme.titleMedium),
              ),
            ),
            Expanded(
              child: booked.isEmpty
                  ? Center(child: Text(l.noBookings))
                  : ListView.builder(
                      itemCount: booked.length,
                      itemBuilder: (context, i) {
                        final r = booked[i];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.event_available),
                            title: Text(l.roomLabel(r.id)),
                            subtitle: Text(
                              '${l.bookerName}: ${r.bookerName}\n'
                              '${l.location}: ${r.latitude.toStringAsFixed(5)}, '
                              '${r.longitude.toStringAsFixed(5)}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              tooltip: l.cancelBooking,
                              icon: const Icon(Icons.cancel),
                              onPressed: () async {
                                final messenger = ScaffoldMessenger.of(context);
                                final ok = await context
                                    .read<AppState>()
                                    .cancelBooking(r);
                                messenger.showSnackBar(SnackBar(
                                  content: Text(
                                      ok ? l.cancelSuccess : l.requestFailed),
                                ));
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
