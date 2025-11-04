# Presensi Online RPL
Aplikasi ini dibuat untuk latihan **Flutter UI (tanpa backend)** dalam rangka persiapan **Uji Kenaikan Level (UKL)**.  
Proyek ini menampilkan simulasi aplikasi **Presensi Online RPL** dengan tampilan modern dan interaktif.

## Deskripsi Proyek
Aplikasi ini berfungsi untuk membantu siswa RPL melakukan **pencatatan presensi** dengan fitur login, dashboard menu, data user, form presensi dengan datepicker, riwayat, dan analisis hasil kehadiran.  
Semua data hanya bersifat **simulasi tampilan (UI)** tanpa koneksi database atau API.

## Fitur-Fitur
| Fitur | Penjelasan |
|-------|-------------|
| **Splash Screen** | Tampilan pembuka selama 3 detik sebelum masuk ke halaman login. |
| **Login Screen** | Halaman login sederhana sebelum menuju dashboard. |
| **Dashboard** | Menu utama yang berisi navigasi ke semua halaman aplikasi. |
| **Data User** | Menampilkan daftar siswa dan kelas. |
| **Presensi (DatePicker)** | Form untuk mencatat kehadiran dengan pilihan tanggal dan status (Hadir, Terlambat, Tidak Hadir). |
| **Riwayat Presensi** | Menampilkan daftar riwayat presensi. |
| **Analisis Presensi** | Menampilkan data total kehadiran, keterlambatan, dan ketidakhadiran. |

## Struktur Folder
lib/
├── main.dart
└── screens/
├── splash_screen.dart
├── login_screen.dart
├── dashboard_screen.dart
├── users_screen.dart
├── attendance_screen.dart
├── history_screen.dart
└── summary_screen.dart

## Cara Menjalankan Project
1. Buka project di **VS Code** atau **Android Studio**  
2. Jalankan perintah berikut satu per satu di terminal:
```bash
flutter clean
flutter pub get
flutter run -d chrome

Penjelasan File Utama

main.dart
Berfungsi sebagai pintu utama aplikasi.
File ini mengatur tema, rute navigasi, dan halaman mana yang ditampilkan pertama kali.

splash_screen.dart
Menampilkan logo dan nama aplikasi selama 3 detik sebelum menuju halaman login.

login_screen.dart
Halaman login dengan input username dan password.
Setelah menekan tombol Masuk, pengguna diarahkan ke halaman Dashboard.

dashboard_screen.dart
Halaman utama aplikasi yang menampilkan empat menu utama:

Data User 

Presensi 

Riwayat Presensi 

Analisis Presensi 

Setiap menu dapat ditekan dan akan berpindah ke halaman sesuai fiturnya.

users_screen.dart
Menampilkan daftar siswa dan kelasnya dalam bentuk ListView Card.
Contoh data:

Talitha Aurely – XI RPL 1

Budi Santoso – XI RPL 2

Siti Rahma – XI RPL 3

attendance_screen.dart
Halaman untuk melakukan pengisian presensi harian.
Fitur utamanya:

Input nama siswa

Pilih tanggal menggunakan DatePicker Flutter

Pilih status kehadiran (Hadir, Terlambat, Tidak Hadir)

Tombol Simpan Presensi yang menampilkan hasil input di Snackbar

Contoh pesan notifikasi:

"Talitha Aurely tercatat sebagai Hadir pada 03 Nov 2025"

history_screen.dart
Menampilkan riwayat kehadiran siswa dalam bentuk daftar tanggal dan status.

summary_screen.dart
Menampilkan ringkasan analisis kehadiran:

Total hari sekolah

Jumlah hadir

Jumlah terlambat

Jumlah tidak hadir
Semua ditampilkan dalam kartu berwarna untuk membedakan status.

Cuplikan Kode Utama
Contoh Login
ElevatedButton(
  onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
  child: const Text("Masuk"),
)

DatePicker Presensi
DateTime? selectedDate;

Future<void> _pickDate() async {
  DateTime? picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2020),
    lastDate: DateTime(2030),
  );
  if (picked != null) setState(() => selectedDate = picked);


pubspec.yaml Final
name: presensi_ui
description: "A Flutter project for Presensi Online RPL"
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: ^3.8.1

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.0
  intl: ^0.19.0
  flutter_animate: ^4.5.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0

flutter:
  uses-material-design: true

Kesimpulan

Aplikasi ini menampilkan simulasi Presensi Online RPL berbasis Flutter UI.
Dengan desain sederhana namun interaktif, aplikasi ini dapat digunakan untuk:

Latihan UI/UX Flutter

Tugas praktik Uji Kenaikan Level (UKL)

Pembelajaran navigasi antar halaman dan penggunaan widget dasar Flutter

Pembuat

Nama: Talitha Aurely
Kelas: XI RPL 7
Sekolah: SMK TELKOM MALANG
Tahun: 2025
