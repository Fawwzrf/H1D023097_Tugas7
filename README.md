# Proyek Tugas 7 (H1D0203097_Tugas7)

Sebuah aplikasi Flutter yang mengimplementasikan Rute Bernama (Named Routes), Side Menu, fungsionalitas Login, dan Local Storage (shared_preferences) dengan alur pengecekan sesi yang modern.

---

## Screenshot Aplikasi

| Halaman Login | Halaman Utama (Home) | Side Menu | Halaman Settings |
| :---: | :---: | :---: | :---: |
|  ![WhatsApp Image 2025-11-17 at 20 55 06](https://github.com/user-attachments/assets/8b5902b1-a6ef-4770-b987-93ec93b853f9)
| ![WhatsApp Image 2025-11-17 at 20 55 061](https://github.com/user-attachments/assets/3f3e25fe-c80e-4634-8a3c-4166374ebee3)
 | ![WhatsApp Image 2025-11-17 at 20 55 063](https://github.com/user-attachments/assets/12232bf5-5626-4881-85a2-29c30262f05c)
 |![WhatsApp Image 2025-11-17 at 20 55 072](https://github.com/user-attachments/assets/c24b8f1e-324d-4b6c-833f-0805d8ce0e10)
  |

---

## Fitur Utama

* **Manajemen Sesi:** Pengguna akan tetap login bahkan setelah menutup aplikasi.
* **Pengecekan Otentikasi:** Aplikasi secara otomatis mengarahkan pengguna ke Halaman Login (jika belum login) atau Halaman Home (jika sudah login).
* **Rute Bernama:** Navigasi yang bersih dan terkelola secara terpusat.
* **Side Menu Modular:** Widget `Drawer` yang dapat digunakan kembali di berbagai halaman.
* **Fungsi Logout:** Membersihkan sesi dan mengarahkan kembali ke Halaman Login.

---

## Penjelasan Kode per Bagian

Berikut adalah penjelasan untuk setiap file penting dalam proyek ini.

### 1. `pubspec.yaml`
File ini mendaftarkan dependensi proyek. Dependensi kunci yang ditambahkan adalah:
* `shared_preferences`: Untuk menyimpan data sesi login secara lokal di perangkat.

### 2. `lib/main.dart`
* **Peran:** File utama dan titik masuk (entry point) aplikasi.
* **Logika:**
    * Mengatur `MaterialApp` sebagai root widget.
    * Mendefinisikan **Rute Bernama (Named Routes)** menggunakan map `routes`. Ini adalah pusat kontrol navigasi aplikasi.
    * Menetapkan rute awal (`initialRoute`) ke `/`, yang akan memuat `AuthCheckPage`.

### 3. `lib/pages/auth_check_page.dart`
* **Peran:** Halaman "penjaga gerbang" atau *splash screen* cerdas.
* **Logika:**
    * Saat halaman dimuat (`initState`), ia memanggil `_checkLoginStatus`.
    * Fungsi ini memeriksa `shared_preferences` untuk mencari nilai boolean `isLoggedIn`.
    * Jika `true`, pengguna diarahkan ke `/home`.
    * Jika `false` (atau `null`), pengguna diarahkan ke `/login`.
    * Selama proses pengecekan, halaman ini menampilkan `CircularProgressIndicator`.

### 4. `lib/pages/login_page.dart`
* **Peran:** Menampilkan form login dan menangani proses autentikasi.
* **Logika:**
    * Menggunakan `Form` dan `TextFormField` untuk validasi input.
    * Saat tombol "LOGIN" ditekan, fungsi `_login` dipanggil.
    * Fungsi `_login` (setelah validasi) menyimpan `isLoggedIn = true` dan `username` ke `shared_preferences`.
    * Setelah berhasil menyimpan, pengguna diarahkan ke `/home` menggunakan `Navigator.pushReplacementNamed` (mengganti halaman, bukan menumpuk).

### 5. `lib/widgets/side_menu.dart`
* **Peran:** Widget modular untuk `Drawer` (Side Menu) yang bisa dipakai ulang.
* **Logika:**
    * Berisi `ListView` dengan semua item menu (Dashboard, Pengaturan, Tentang, Logout).
    * Setiap item navigasi (Dashboard, Pengaturan, Tentang) menggunakan `Navigator.pushReplacementNamed` untuk berpindah halaman tanpa menumpuk *history* navigasi.
    * Item "Logout" memanggil fungsi `_logout` yang akan **membersihkan (`.clear()`) semua data** di `shared_preferences`.
    * Setelah sesi dihapus, pengguna diarahkan kembali ke `/login` menggunakan `Navigator.pushNamedAndRemoveUntil` untuk memastikan semua halaman sebelumnya (seperti Home, Settings) terhapus dari tumpukan.

### 6. `lib/pages/home_page.dart`
* **Peran:** Halaman dashboard utama yang menyapa pengguna.
* **Logika:**
    * Memanggil `SideMenu` di properti `drawer`.
    * Saat `initState`, ia memanggil `_loadUsername` untuk mengambil nama pengguna dari `shared_preferences`.
    * Menampilkan nama pengguna yang sudah disimpan dalam sebuah `Card` yang menarik.

### 7. `lib/pages/about_page.dart` & `lib/pages/settings_page.dart`
* **Peran:** Halaman statis dan contoh halaman tambahan untuk menunjukkan navigasi.
* **Logika:**
    * Keduanya juga memanggil `SideMenu` di properti `drawer` mereka.
    * Ini menunjukkan bagaimana `SideMenu` yang modular dapat dengan mudah diimplementasikan di seluruh bagian aplikasi.
    * `SettingsPage` juga menunjukkan contoh penggunaan `SwitchListTile` untuk interaksi pengguna.
