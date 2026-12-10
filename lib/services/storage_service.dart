import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/room_booking.dart';

abstract class BookingStorage {
  Future<List<RoomBooking>> load();
  Future<void> save(List<RoomBooking> rooms);
}

/// Penyimpanan persisten ke file lokal room_bookings.json.
class FileBookingStorage implements BookingStorage {
  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/room_bookings.json');
  }

  @override
  Future<List<RoomBooking>> load() async {
    try {
      final f = await _file();
      if (!await f.exists()) return [];
      final list = jsonDecode(await f.readAsString()) as List<dynamic>;
      return list
          .map((e) => RoomBooking.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> save(List<RoomBooking> rooms) async {
    final f = await _file();
    await f.writeAsString(jsonEncode(rooms.map((e) => e.toJson()).toList()));
  }
}
