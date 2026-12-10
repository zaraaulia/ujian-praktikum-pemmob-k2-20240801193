// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Study Room Booking';

  @override
  String get bookRoom => 'Book Room';

  @override
  String get cancelBooking => 'Cancel Booking';

  @override
  String get bookingSummary => 'Booking Summary';

  @override
  String get bookerName => 'Booker Name';

  @override
  String get roomName => 'Room Name';

  @override
  String get notes => 'Notes';

  @override
  String get bookedRooms => 'Booked Rooms';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterBookerName => 'Enter booker name';

  @override
  String get delete => 'Delete';

  @override
  String get rooms => 'Discussion Rooms';

  @override
  String get profile => 'Profile & Settings';

  @override
  String get language => 'Language';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get english => 'English';

  @override
  String get booked => 'Booked';

  @override
  String get available => 'Available';

  @override
  String get bookSuccess => 'Room booked successfully';

  @override
  String get cancelSuccess => 'Booking cancelled';

  @override
  String get deleteSuccess => 'Room deleted';

  @override
  String get requestFailed => 'Request failed. Please check your connection.';

  @override
  String get noBookings => 'No active bookings yet';

  @override
  String get noRooms => 'No rooms available';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get totalBooked => 'Rooms booked';

  @override
  String get studentIdentity => 'Student Identity';

  @override
  String get welcomeSubtitle => 'Reserve campus discussion rooms easily';

  @override
  String get enterPortal => 'Enter Booking Portal';

  @override
  String get facilities => 'Facilities';

  @override
  String roomLabel(int id) {
    return 'Discussion Room $id';
  }
}
