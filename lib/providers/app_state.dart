import 'package:flutter/material.dart';

import '../config.dart';
import '../models/room_booking.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    required this.api,
    required this.storage,
    required this.locationService,
  });

  final ApiService api;
  final BookingStorage storage;
  final LocationService locationService;

  List<RoomBooking> _rooms = [];
  bool _loading = false;
  bool _hasError = false;
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = AppConfig.defaultLocale;

  List<RoomBooking> get rooms => List.unmodifiable(_rooms);
  List<RoomBooking> get bookedRooms =>
      _rooms.where((r) => r.isBooked).toList();
  int get bookedCount => countBooked(_rooms);
  bool get loading => _loading;
  bool get hasError => _hasError;
  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;
  Locale get locale => _locale;

  RoomBooking? roomById(int id) {
    for (final r in _rooms) {
      if (r.id == id) return r;
    }
    return null;
  }

  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _themeMode = value ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }

  /// Muat data lokal dulu; jika kosong ambil 5 data dari API lalu simpan.
  Future<void> init() async {
    _loading = true;
    _hasError = false;
    notifyListeners();
    try {
      _rooms = await storage.load();
      if (_rooms.isEmpty) {
        _rooms = await api.fetchRooms();
        await storage.save(_rooms);
      }
    } catch (_) {
      _hasError = true;
    }
    _loading = false;
    notifyListeners();
  }

  Future<bool> _guard(Future<void> Function() action) async {
    _loading = true;
    notifyListeners();
    try {
      await action();
      return true;
    } catch (_) {
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void _replace(RoomBooking updated) {
    _rooms = [for (final r in _rooms) r.id == updated.id ? updated : r];
  }

  /// Pesan ruang: ambil lokasi (LBS) -> POST (NIM di judul) -> simpan lokal.
  Future<bool> bookRoom(RoomBooking room, String bookerName, String notes) {
    return _guard(() async {
      final loc = await locationService.current();
      final booked = room.copyWith(
        bookerName: bookerName,
        notes: notes.isEmpty ? room.notes : notes,
        isBooked: true,
        latitude: loc.lat,
        longitude: loc.lng,
      );
      final body = booked.toJson()
        ..remove('id')
        ..['roomName'] = '${booked.roomName} - ${AppConfig.nim}' // NIM di judul
        ..['userId'] = 1;
      await api.postBooking(body);
      _replace(booked);
      await storage.save(_rooms);
    });
  }

  /// Batalkan reservasi: DELETE API -> reset status lokal.
  Future<bool> cancelBooking(RoomBooking room) {
    return _guard(() async {
      await api.deleteRoom(room.id);
      _replace(room.copyWith(
        bookerName: '',
        isBooked: false,
        latitude: 0.0,
        longitude: 0.0,
      ));
      await storage.save(_rooms);
    });
  }

  /// Hapus item: DELETE API -> hapus dari daftar lokal.
  Future<bool> deleteRoom(int id) {
    return _guard(() async {
      await api.deleteRoom(id);
      _rooms = _rooms.where((r) => r.id != id).toList();
      await storage.save(_rooms);
    });
  }
}
