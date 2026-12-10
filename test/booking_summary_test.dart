import 'package:flutter_test/flutter_test.dart';
import 'package:study_room_booking/providers/app_state.dart';

import 'helpers.dart';

void main() {
  test('jumlah ruang isBooked setelah pemesanan dan pembatalan', () async {
    final state = AppState(
      api: FakeApi(),
      storage: FakeStorage(),
      locationService: FakeLocation(),
    );
    await state.init();
    expect(state.rooms.length, 5);
    expect(state.bookedCount, 0);

    await state.bookRoom(state.rooms[0], 'Siti', '');
    await state.bookRoom(state.rooms[1], 'Budi', 'Rapat');
    expect(state.bookedCount, 2);
    expect(state.roomById(1)!.latitude, -6.1754);

    await state.cancelBooking(state.roomById(1)!);
    expect(state.bookedCount, 1);
    expect(state.roomById(1)!.isBooked, false);
  });
}
