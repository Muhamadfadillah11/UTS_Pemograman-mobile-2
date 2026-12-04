# Aplikasi Profil Mahasiswa

Aplikasi profil mahasiswa berbasis **Flutter** dan **Dart**. Aplikasi ini menampilkan informasi pribadi, identitas akademik, hobi, keterampilan, serta band dan lagu favorit dalam satu tampilan yang responsif.

## Identitas Pengembang

| Keterangan | Informasi |
|---|---|
| Nama | Muhamad Fadillah Suhada |
| NIM | 24552011018 |
| Program Studi | Teknik Informatika |
| Mata Kuliah | Pemrograman Mobile 2 |

## Deskripsi Aplikasi

Aplikasi Profil Mahasiswa dibuat sebagai media untuk menampilkan informasi diri mahasiswa melalui antarmuka aplikasi mobile. Tampilan disusun dalam beberapa bagian agar informasi mudah dibaca dan terlihat lebih menarik. Pengguna dapat melihat identitas mahasiswa, informasi kontak, daftar hobi, tingkat keterampilan, serta informasi musik favorit.

## Fitur Aplikasi

1. **Profil mahasiswa** — menampilkan nama, NIM, foto profil, dan bio singkat.
2. **Status mahasiswa** — status dapat diganti dengan mengetuk label status. Pilihan status berputar antara Mahasiswa Aktif, Sedang Cuti, dan Lulus.
3. **Informasi dan kontak** — menampilkan program studi, email, dan nomor telepon. Email dan nomor telepon dapat disalin ke clipboard dengan mengetuk kartu informasinya.
4. **Daftar hobi** — menampilkan hobi dalam bentuk grid dengan ikon yang disesuaikan berdasarkan nama hobi.
5. **Daftar keterampilan** — menampilkan nama skill dan persentase tingkat penguasaan melalui indikator progres.
6. **Band favorit** — menampilkan band favorit dan daftar lagu yang dicantumkan.
7. **Mode terang dan gelap** — pengguna dapat mengganti tampilan melalui tombol pada bagian header.
8. **Pilihan warna tema** — pengguna dapat memilih warna dasar tema dari beberapa pilihan warna.
9. **Animasi tampilan** — beberapa bagian halaman menggunakan animasi fade dan slide saat ditampilkan.
10. **Tampilan adaptif** — konten dibatasi lebar maksimumnya dan susunan grid menyesuaikan lebar layar.

## Teknologi yang Digunakan

- **Flutter** sebagai framework pengembangan aplikasi.
- **Dart** sebagai bahasa pemrograman.
- **flutter_bloc** untuk pengelolaan state warna tema melalui `ThemeCubit` dan `BlocBuilder`.
- **google_fonts** untuk menggunakan tipografi Poppins.
- **Material 3** untuk komponen dan sistem desain antarmuka.

## Struktur Folder Utama

```text
profil_mahasiswa/
├── assets/
│   └── images/
│       ├── foto.jpg
│       └── header_arctic.png
├── lib/
│   ├── cubit/
│   │   └── theme_cubit.dart
│   ├── models/
│   │   └── profile.dart
│   ├── pages/
│   │   └── profil_page.dart
│   ├── widgets/
│   │   ├── band_card.dart
│   │   ├── fade_slide.dart
│   │   ├── hobby_item.dart
│   │   ├── info_card.dart
│   │   ├── section_title.dart
│   │   └── skill_item.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Aplikasi

Pastikan Flutter SDK dan perangkat atau emulator sudah tersedia.

1. Buka folder proyek `profil_mahasiswa` melalui Visual Studio Code atau terminal.
2. Unduh dependensi:

   ```bash
   flutter pub get
   ```

3. Jalankan pemeriksaan kode (opsional):

   ```bash
   flutter analyze
   ```

4. Jalankan aplikasi pada perangkat atau emulator:

   ```bash
   flutter run
   ```

## Konfigurasi Data Profil

Data profil diatur pada objek `Profile` di dalam file `lib/pages/profil_page.dart`. Untuk menyesuaikan data, ubah nilai nama, NIM, jurusan, email, telepon, bio, hobi, band, lagu, dan daftar skill sesuai data yang benar.

Gambar profil dan gambar header disimpan di folder `assets/images/`. Jika mengganti gambar, sesuaikan nama atau lokasi file pada kode dan pastikan folder aset tetap terdaftar pada bagian `flutter.assets` di `pubspec.yaml`.

> **Catatan:** Pastikan alamat email dan nomor telepon yang ditampilkan merupakan data yang memang ingin dipublikasikan sebelum mengunggah repositori ke GitHub.

## Dokumentasi Tampilan

Tambahkan tangkapan layar aplikasi pada bagian ini setelah aplikasi dijalankan. Contoh susunan berkas:

```text
screenshots/
├── profil-utama.png
├── mode-gelap.png
└── pilihan-warna.png
```

Setelah gambar dimasukkan ke folder `screenshots`, tampilkan di README dengan format berikut:

```markdown
![Halaman profil](screenshots/profil-utama.png)
![Mode gelap](screenshots/mode-gelap.png)
![Pilihan warna tema](screenshots/pilihan-warna.png)
```

## Catatan Pengembangan

- `ThemeCubit` menyimpan warna dasar tema yang dipilih pengguna.
- Mode terang dan gelap saat ini dikelola oleh state pada widget utama.
- Data profil masih ditulis langsung di dalam kode, belum menggunakan database atau layanan backend.
- Persentase keterampilan merupakan nilai yang ditentukan pada data profil dan dapat disesuaikan.

## Lisensi

Proyek ini dibuat untuk keperluan pembelajaran dan tugas perkuliahan. Aset gambar yang digunakan perlu dipastikan memiliki hak penggunaan yang sesuai apabila repositori dipublikasikan secara umum.
