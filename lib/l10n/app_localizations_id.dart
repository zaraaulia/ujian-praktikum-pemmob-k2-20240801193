// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Reservasi Ruang Diskusi';

  @override
  String get bookRoom => 'Pesan Ruang';

  @override
  String get cancelBooking => 'Batalkan Reservasi';

  @override
  String get bookingSummary => 'Ringkasan Reservasi';

  @override
  String get bookerName => 'Nama Pemesan';

  @override
  String get roomName => 'Nama Ruang';

  @override
  String get notes => 'Catatan';

  @override
  String get bookedRooms => 'Ruang Dipesan';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterBookerName => 'Masukkan nama pemesan';

  @override
  String get delete => 'Hapus';

  @override
  String get rooms => 'Ruang Diskusi';

  @override
  String get profile => 'Profil & Pengaturan';

  @override
  String get language => 'Bahasa';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get english => 'Inggris';

  @override
  String get booked => 'Dipesan';

  @override
  String get available => 'Tersedia';

  @override
  String get bookSuccess => 'Ruang berhasil dipesan';

  @override
  String get cancelSuccess => 'Reservasi dibatalkan';

  @override
  String get deleteSuccess => 'Ruang dihapus';

  @override
  String get requestFailed => 'Permintaan gagal. Periksa koneksi Anda.';

  @override
  String get noBookings => 'Belum ada reservasi aktif';

  @override
  String get noRooms => 'Tidak ada ruang tersedia';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get totalBooked => 'Ruang dipesan';

  @override
  String get studentIdentity => 'Identitas Mahasiswa';

  @override
  String get welcomeSubtitle => 'Pesan ruang diskusi kampus dengan mudah';

  @override
  String get enterPortal => 'Masuk Portal Reservasi';

  @override
  String get facilities => 'Fasilitas';

  @override
  String roomLabel(int id) {
    return 'Ruang Diskusi $id';
  }
}
