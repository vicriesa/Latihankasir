# Sistem Kepegawaian PT Sejahtera

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Pegawai (abstract)  -> id, nama, gajipokok
 |- Pegawaitetap  -> + tunjangan   with Bonus
 |- Pegawaikontrak  -> + lamakontrak

mixin Bonus -> hitungBonus(persen, gajipokok)
```

| File | Isi |
|---|---|
| `pegawai.dart` | Kelas abstrak `Pegawai` dengan getter dan setter |
| `pegawaitetap.dart` | `Pegawaitetap` (turunan pertama) |
| `pegawaikontrak.dart` | `Pegawaikontrak` (turunan kedua) |
| `bonus.dart` | Mixin `Bonus`: bonus = persentase tertentu dari gaji pokok |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti admin hrd, keluar |

## Rumus mixin

`hitungBonus`: `gajipokok * persen / 100`

Mixin hanya dipakai oleh `Pegawaitetap`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Pegawai
2. Lihat Pegawai
3. Hapus Pegawai
4. Ganti Admin HRD (Admin HRD 1 atau Admin HRD 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Bonus` juga ke `Pegawaikontrak`.
4. Catat admin hrd yang menambah data ke dalam objek.
