import 'package:flutter/material.dart';

/// Konfigurasi identitas & aturan NIM.
/// NIM 20240801193 -> digit terakhir 3 = GANJIL.
class AppConfig {
  static const String nim = '20240801193';
  static const String nim3 = '193'; // 3 digit terakhir NIM
  static const String studentName = 'Zahra Aulia Putri';
  static const String className = 'KH002';
  static const String category = 'Ganjil';
  static const String packageName = 'Paket 4 (Set B) - Study Room Booking';

  static const Locale defaultLocale = Locale('id'); // Ganjil -> Indonesia
  static const Color seedColor = Colors.deepOrange; // Ganjil -> Oranye
}
