# Perpustakaan Cerdas

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Buku (abstract)  -> id, nama, dendaperhari, penulis
 |- Bukufisik  -> + rak   with Denda
 |- Bukudigital  -> + ukuranfile

mixin Denda -> hitungDenda(harittelat, dendaperhari)
```

| File | Isi |
|---|---|
| `buku.dart` | Kelas abstrak `Buku` dengan getter dan setter |
| `bukufisik.dart` | `Bukufisik` (turunan pertama) |
| `bukudigital.dart` | `Bukudigital` (turunan kedua) |
| `denda.dart` | Mixin `Denda`: total denda keterlambatan = denda per hari x jumlah hari terlambat |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti pustakawan, keluar |

## Rumus mixin

`hitungDenda`: `dendaperhari * harittelat`

Mixin hanya dipakai oleh `Bukufisik`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Buku
2. Lihat Buku
3. Hapus Buku
4. Ganti Pustakawan (Pustakawan 1 atau Pustakawan 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Denda` juga ke `Bukudigital`.
4. Catat pustakawan yang menambah data ke dalam objek.
