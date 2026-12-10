import 'package:study_room_booking/models/room_booking.dart';
import 'package:study_room_booking/services/api_service.dart';
import 'package:study_room_booking/services/location_service.dart';
import 'package:study_room_booking/services/storage_service.dart';

class FakeApi implements ApiService {
  @override
  Future<List<RoomBooking>> fetchRooms() async => List.generate(
        5,
        (i) => RoomBooking(
          id: i + 1,
          roomName: 'Ruang ${i + 1}',
          notes: 'Fasilitas ${i + 1}',
        ),
      );

  @override
  Future<void> postBooking(Map<String, dynamic> body) async {}

  @override
  Future<void> deleteRoom(int id) async {}
}

class FakeStorage implements BookingStorage {
  List<RoomBooking> _data = [];

  @override
  Future<List<RoomBooking>> load() async => _data;

  @override
  Future<void> save(List<RoomBooking> rooms) async => _data = rooms;
}

class FakeLocation implements LocationService {
  @override
  Future<({double lat, double lng})> current() async =>
      (lat: -6.1754, lng: 106.8272);
}
