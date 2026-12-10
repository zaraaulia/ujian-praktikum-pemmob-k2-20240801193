import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/room_booking.dart';
import '../providers/app_state.dart';

/// Halaman 3: Detail Ruang & Form Reservasi (+ LBS saat menekan Pesan Ruang)
class RoomDetailPage extends StatefulWidget {
  const RoomDetailPage({super.key, required this.roomId});
  final int roomId;

  @override
  State<RoomDetailPage> createState() => _RoomDetailPageState();
}

class _RoomDetailPageState extends State<RoomDetailPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _book(AppState state, RoomBooking room) async {
    if (!_formKey.currentState!.validate()) return;
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await state.bookRoom(
        room, _nameCtrl.text.trim(), _notesCtrl.text.trim());
    messenger.showSnackBar(
        SnackBar(content: Text(ok ? l.bookSuccess : l.requestFailed)));
  }

  Future<void> _cancel(AppState state, RoomBooking room) async {
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await state.cancelBooking(room);
    messenger.showSnackBar(
        SnackBar(content: Text(ok ? l.cancelSuccess : l.requestFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Consumer<AppState>(
      builder: (context, state, _) {
        final room = state.roomById(widget.roomId);
        return Scaffold(
          appBar: AppBar(title: Text('#${AppConfig.nim3} | ${l.appTitle}')),
          body: room == null
              ? Center(child: Text(l.noRooms))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.roomLabel(room.id),
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(room.roomName,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 8),
                      Text('${l.facilities}: ${room.notes}'),
                      const SizedBox(height: 16),
                      if (room.isBooked)
                        _bookedInfo(context, l, state, room)
                      else
                        _form(l, state, room),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _bookedInfo(
      BuildContext context, AppLocalizations l, AppState state, RoomBooking r) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${l.bookerName}: ${r.bookerName}'),
            const SizedBox(height: 4),
            Text('${l.location}: ${r.latitude.toStringAsFixed(5)}, '
                '${r.longitude.toStringAsFixed(5)}'),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: state.loading ? null : () => _cancel(state, r),
              icon: const Icon(Icons.cancel),
              label: Text(l.cancelBooking),
            ),
          ],
        ),
      ),
    );
  }

  Widget _form(AppLocalizations l, AppState state, RoomBooking room) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            key: const Key('bookerField'),
            controller: _nameCtrl,
            decoration: InputDecoration(
              labelText: l.bookerName,
              border: const OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l.enterBookerName : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _notesCtrl,
            decoration: InputDecoration(
              labelText: l.notes,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              key: const Key('bookButton'),
              onPressed: state.loading ? null : () => _book(state, room),
              icon: state.loading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.my_location),
              label: Text(l.bookRoom),
            ),
          ),
        ],
      ),
    );
  }
}
