import 'dart:io';
import 'buku.dart';
import 'bukudigital.dart';
import 'bukufisik.dart';

// Katalog menyimpan semua objek buku yang ditambahkan selama program berjalan.
List<Buku> katalog = [];
// Nomor ID diberikan ke buku baru dan bertambah setelah data berhasil dibuat.
int nomor = 1;

// Titik awal program: tampilkan menu berulang kali.
void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahdata();
        break;
      case '2':
        lihatdata();
        break;
      case '3':
        hapusdata();
        break;
      case '0':
        print('Terima kasih, program selesai');
        return;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print('\n--Perpustakaan Cerdas--');
  print('====================================');
  print('1. Tambah Buku');
  print('2. Lihat Buku');
  print('3. Hapus Buku');
  print('0. Keluar');
  print('====================================');
}

// Fungsi bantu untuk membaca masukan dari pengguna.
String bacateks(String label) {
  stdout.write('$label: ');
  return (stdin.readLineSync() ?? '').trim();
}

double bacaangka(String label) {
  stdout.write('$label: ');
  return double.tryParse(stdin.readLineSync() ?? '') ?? 0;
}

int bacaint(String label) {
  stdout.write('$label: ');
  return int.tryParse(stdin.readLineSync() ?? '') ?? 0;
}

// Alur tambah: pilih jenis, isi data, buat objek sesuai jenis, simpan ke katalog.
void tambahdata() {
  print('\n--Tambah Buku--');
  print('1. Buku Fisik');
  print('2. Buku Digital');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Judul Buku');
  if (nama.isEmpty) {
    print('Judul Buku tidak boleh kosong');
    return;
  }
  String penulis = bacateks('Penulis');
  double dendaperhari = bacaangka('Denda per Hari Keterlambatan');
  if (dendaperhari <= 0) {
    print('Denda per Hari Keterlambatan harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    String rak = bacateks('Lokasi Rak');
    var data = Bukufisik(
      id: nomor,
      nama: nama,
      dendaperhari: dendaperhari,
      penulis: penulis,
      rak: rak,
    );
    stdout.write('Buku terlambat dikembalikan? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int harittelat = bacaint('Jumlah hari terlambat');
      data.sethasil = data.hitungDenda(harittelat, dendaperhari);
    }
    katalog.add(data);
  } else {
    double ukuranfile = bacaangka('Ukuran File (MB)');
    var data = Bukudigital(
      id: nomor,
      nama: nama,
      dendaperhari: dendaperhari,
      penulis: penulis,
      ukuranfile: ukuranfile,
    );
    katalog.add(data);
  }

  nomor++;
  print('Buku berhasil ditambahkan');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data buku masih kosong');
    return;
  }

  print('\n=== Daftar Buku ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Bukufisik) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tidak ada denda';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Penulis: ${element.getpenulis} | Denda per Hari Keterlambatan: ${element.getdendaperhari} | Rak: ${element.getrak} | Total Denda: $hasil',
      );
    } else if (element is Bukudigital) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Penulis: ${element.getpenulis} | Denda per Hari Keterlambatan: ${element.getdendaperhari} | MB: ${element.getukuranfile}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data buku masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID buku yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Buku dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Buku berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
