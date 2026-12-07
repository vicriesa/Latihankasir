# Sistem Administrasi Sekolah

Latihan OOP Dart dengan pola yang sama seperti proyek LatihanUas (Supermarket Apa Adanya).

## Struktur kelas

```text
Siswa (abstract)  -> id, nama, spp, kelas
 |- Siswareguler  -> + jalur   with Potonganspp
 |- Siswabeasiswa  -> + pemberi

mixin Potonganspp -> hitungPotongan(persen, spp)
```

| File | Isi |
|---|---|
| `siswa.dart` | Kelas abstrak `Siswa` dengan getter dan setter |
| `siswareguler.dart` | `Siswareguler` (turunan pertama) |
| `siswabeasiswa.dart` | `Siswabeasiswa` (turunan kedua) |
| `potonganspp.dart` | Mixin `Potonganspp`: spp bulanan setelah dikurangi potongan |
| `main.dart` | Menu interaktif: tambah, lihat, hapus, ganti operator, keluar |

## Rumus mixin

`hitungPotongan`: `spp - (spp * persen / 100)`

Mixin hanya dipakai oleh `Siswareguler`, sedangkan jenis lainnya tidak punya fitur ini.

## Cara menjalankan

```bash
dart run main.dart
```

## Menu

1. Tambah Siswa
2. Lihat Siswa
3. Hapus Siswa
4. Ganti Operator (Operator 1 atau Operator 2)
0. Keluar

## Latihan tambahan

1. Tambahkan menu edit data berdasarkan ID.
2. Tambahkan fitur cari berdasarkan nama.
3. Pasang mixin `Potonganspp` juga ke `Siswabeasiswa`.
4. Catat operator yang menambah data ke dalam objek.
