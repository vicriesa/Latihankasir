# Rental Kendaraan Maju Jaya

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Kendaraan (abstract)  -> id, nama, tarif
 |- Mobil  -> + jumlahkursi   with Asuransi
 |- Motor  -> + cc

mixin Asuransi -> hitungAsuransi(persen, tarif)
```

| File | Isi |
|---|---|
| `kendaraan.dart` | Kelas abstrak `Kendaraan` dengan getter dan setter |
| `mobil.dart` | `Mobil` (turunan pertama) |
| `motor.dart` | `Motor` (turunan kedua) |
| `asuransi.dart` | Mixin `Asuransi`: total tarif sewa per hari setelah ditambah biaya asuransi |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti petugas, keluar |

## Rumus mixin

`hitungAsuransi`: `tarif + (tarif * persen / 100)`

Mixin hanya dipakai oleh `Mobil`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Kendaraan
2. Lihat Kendaraan
3. Hapus Kendaraan
4. Ganti Petugas (Petugas 1 atau Petugas 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Asuransi` juga ke `Motor`.
4. Catat petugas yang menambah data ke dalam objek.
