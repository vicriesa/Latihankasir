# Toko Elektronik Sinar Terang

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Barang (abstract)  -> id, nama, harga
 |- Laptop  -> + ram   with Garansi
 |- Handphone  -> + memori

mixin Garansi -> hitungGaransi(bulan, harga)
```

| File | Isi |
|---|---|
| `barang.dart` | Kelas abstrak `Barang` dengan getter dan setter |
| `laptop.dart` | `Laptop` (turunan pertama) |
| `handphone.dart` | `Handphone` (turunan kedua) |
| `garansi.dart` | Mixin `Garansi`: biaya garansi tambahan = 1% dari harga untuk setiap bulan |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti kasir, keluar |

## Rumus mixin

`hitungGaransi`: `harga * 0.01 * bulan`

Mixin hanya dipakai oleh `Laptop`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Barang
2. Lihat Barang
3. Hapus Barang
4. Ganti Kasir (Kasir 1 atau Kasir 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Garansi` juga ke `Handphone`.
4. Catat kasir yang menambah data ke dalam objek.
