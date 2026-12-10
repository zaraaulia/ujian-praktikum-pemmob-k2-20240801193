import 'package:flutter_test/flutter_test.dart';
import 'package:study_room_booking/models/room_booking.dart';

void main() {
  test('RoomBooking.fromJson memetakan data /posts dengan nilai default', () {
    final json = {
      'userId': 1,
      'id': 1,
      'title': 'Ruang Diskusi A',
      'body': 'AC, proyektor, papan tulis',
    };
    final room = RoomBooking.fromJson(json);

    expect(room.id, 1);
    expect(room.roomName, 'Ruang Diskusi A');
    expect(room.notes, 'AC, proyektor, papan tulis');
    expect(room.bookerName, '');
    expect(room.isBooked, false);
    expect(room.latitude, 0.0);
    expect(room.longitude, 0.0);
  });

  test('toJson lalu fromJson menghasilkan data yang sama', () {
    const room = RoomBooking(
      id: 7,
      roomName: 'Ruang B',
      bookerName: 'Siti',
      notes: 'Diskusi',
      isBooked: true,
      latitude: -6.1754,
      longitude: 106.8272,
    );
    final copy = RoomBooking.fromJson(room.toJson());
    expect(copy.roomName, 'Ruang B');
    expect(copy.bookerName, 'Siti');
    expect(copy.isBooked, true);
    expect(copy.latitude, -6.1754);
  });
}
