# Rumah Sakit Sehat Sentosa

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Pasien (abstract)  -> id, nama, biaya, usia
 |- Pasienrawatinap  -> + kamar   with Asuransi
 |- Pasienrawatjalan  -> + poli

mixin Asuransi -> hitungBiayaAsuransi(persen, biaya)
```

| File | Isi |
|---|---|
| `pasien.dart` | Kelas abstrak `Pasien` dengan getter dan setter |
| `pasienrawatinap.dart` | `Pasienrawatinap` (turunan pertama) |
| `pasienrawatjalan.dart` | `Pasienrawatjalan` (turunan kedua) |
| `asuransi.dart` | Mixin `Asuransi`: biaya yang harus dibayar pasien setelah ditanggung asuransi |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti admin, keluar |

## Rumus mixin

`hitungBiayaAsuransi`: `biaya - (biaya * persen / 100)`

Mixin hanya dipakai oleh `Pasienrawatinap`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Pasien
2. Lihat Pasien
3. Hapus Pasien
4. Ganti Admin (Admin 1 atau Admin 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Asuransi` juga ke `Pasienrawatjalan`.
4. Catat admin yang menambah data ke dalam objek.
