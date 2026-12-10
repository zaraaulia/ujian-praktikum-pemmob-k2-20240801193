import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/room_booking.dart';
import '../providers/app_state.dart';
import 'room_detail_page.dart';

/// Halaman 2: Daftar Ruang Diskusi (GridView 2 kolom - NIM Ganjil)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Consumer<AppState>(
      builder: (context, state, _) {
        if (state.loading && state.rooms.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.rooms.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state.hasError ? l.requestFailed : l.noRooms),
                const SizedBox(height: 12),
                FilledButton(onPressed: state.init, child: Text(l.tryAgain)),
              ],
            ),
          );
        }
        return Stack(
          children: [
            GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: state.rooms.length,
              itemBuilder: (context, i) => _RoomCard(room: state.rooms[i]),
            ),
            if (state.loading) const LinearProgressIndicator(),
          ],
        );
      },
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room});
  final RoomBooking room;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: cs.primary),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RoomDetailPage(roomId: room.id)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.meeting_room, color: cs.primary, size: 32),
              const SizedBox(height: 8),
              Text(
                l.roomLabel(room.id),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: Text(
                  room.roomName,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(room.isBooked ? l.booked : l.available),
                      backgroundColor: room.isBooked
                          ? cs.errorContainer
                          : cs.primaryContainer,
                    ),
                  ),
                  IconButton(
                    tooltip: l.delete,
                    icon: Icon(Icons.delete, color: cs.error),
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      final ok = await context
                          .read<AppState>()
                          .deleteRoom(room.id);
                      messenger.showSnackBar(SnackBar(
                        content:
                            Text(ok ? l.deleteSuccess : l.requestFailed),
                      ));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
