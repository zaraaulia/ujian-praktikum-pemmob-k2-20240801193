# Ujian Praktikum Pemrograman Mobile - Set B (Kelas Kedua)

| | |
|---|---|
| Nama Lengkap | ISI NAMA LENGKAP |
| NIM | 20240801193 |
| Kategori NIM | Ganjil (digit terakhir 3) |
| Kelas | ISI KELAS |
| Paket Soal | Paket 4 (Set B) - Reservasi Ruang Diskusi Kampus (Study Room Booking) |

## Penerapan Aturan NIM Ganjil
- AppBar: `#193 | Reservasi Ruang Diskusi`
- GridView 2 kolom + Navigation Drawer
- Tema Oranye (deepOrange), tombol Light/Dark di AppBar
- Bahasa default Indonesia (`id`), bisa diganti ke English di halaman Profil
- NIM ditulis di **judul** data POST (`roomName`: `<nama ruang> - 20240801193`)

## Cara Menjalankan
```bash
flutter create . --platforms=android --project-name study_room_booking
flutter pub get          # sekaligus generate l10n
flutter run
flutter test
flutter build apk --release
```

### Konfigurasi Android (wajib sebelum build)
Edit `android/app/src/main/AndroidManifest.xml`, tambahkan di dalam `<manifest>` (sebelum `<application>`):
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```
Tanpa izin INTERNET, APK release tidak bisa memanggil REST API.

## Screenshot
(Tambahkan 5 halaman, Light/Dark, ID/EN, dan output `flutter test`)

## Release
File `app-release.apk` ada di GitHub Releases / folder `release/`.
