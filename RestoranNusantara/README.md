# Restoran Nusantara

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Menu (abstract)  -> id, nama, harga
 |- Makanan  -> + tingkatpedas   with Diskon
 |- Minuman  -> + ukuran

mixin Diskon -> hargaDiskon(persen, harga)
```

| File | Isi |
|---|---|
| `menu.dart` | Kelas abstrak `Menu` dengan getter dan setter |
| `makanan.dart` | `Makanan` (turunan pertama) |
| `minuman.dart` | `Minuman` (turunan kedua) |
| `diskon.dart` | Mixin `Diskon`: harga setelah dipotong diskon |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti kasir, keluar |

## Rumus mixin

`hargaDiskon`: `harga - (harga * persen / 100)`

Mixin hanya dipakai oleh `Makanan`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Menu
2. Lihat Menu
3. Hapus Menu
4. Ganti Kasir (Kasir 1 atau Kasir 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Diskon` juga ke `Minuman`.
4. Catat kasir yang menambah data ke dalam objek.
