import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/room_booking.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const String _base = 'https://jsonplaceholder.typicode.com/posts';

  /// GET 5 ruang awal.
  Future<List<RoomBooking>> fetchRooms() async {
    final res = await _client.get(Uri.parse('$_base?_limit=5'));
    if (res.statusCode != 200) {
      throw Exception('GET gagal: ${res.statusCode}');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    final rooms = list
        .map((e) => RoomBooking.fromJson(e as Map<String, dynamic>))
        .toList();

    // Ganti teks Latin dari API dengan teks Indonesia (ubah sesuka Anda)
    const names = [
      'Ruang Diskusi Perpustakaan A',
      'Ruang Diskusi Perpustakaan B',
      'Ruang Belajar Gedung Rektorat',
      'Ruang Diskusi Lab Komputer',
      'Ruang Kolaborasi Lantai 2',
    ];
    const facilities = [
      'AC, proyektor, papan tulis, kapasitas 8 orang',
      'AC, TV layar lebar, colokan listrik, kapasitas 6 orang',
      'AC, whiteboard, WiFi cepat, kapasitas 10 orang',
      'AC, komputer, proyektor, kapasitas 12 orang',
      'AC, sofa, papan tulis, kapasitas 5 orang',
    ];

    return [
      for (var i = 0; i < rooms.length; i++)
        rooms[i].copyWith(
          roomName: names[i % names.length],
          notes: facilities[i % facilities.length],
        ),
    ];
  }

  /// POST reservasi baru.
  Future<void> postBooking(Map<String, dynamic> body) async {
    final res = await _client.post(
      Uri.parse(_base),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(body),
    );
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('POST gagal: ${res.statusCode}');
    }
  }

  /// DELETE berdasarkan ID.
  Future<void> deleteRoom(int id) async {
    final res = await _client.delete(Uri.parse('$_base/$id'));
    if (res.statusCode != 200) {
      throw Exception('DELETE gagal: ${res.statusCode}');
    }
  }
}
