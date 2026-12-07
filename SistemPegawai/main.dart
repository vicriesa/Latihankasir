import 'dart:io';
import 'pegawai.dart';
import 'pegawaikontrak.dart';
import 'pegawaitetap.dart';

// Katalog menyimpan semua objek pegawai yang ditambahkan selama program berjalan.
List<Pegawai> katalog = [];
// Nomor ID diberikan ke pegawai baru dan bertambah setelah data berhasil dibuat.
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
  print('\n--Sistem Kepegawaian PT Sejahtera--');
  print('====================================');
  print('1. Tambah Pegawai');
  print('2. Lihat Pegawai');
  print('3. Hapus Pegawai');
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
  print('\n--Tambah Pegawai--');
  print('1. Pegawai Tetap');
  print('2. Pegawai Kontrak');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Pegawai');
  if (nama.isEmpty) {
    print('Nama Pegawai tidak boleh kosong');
    return;
  }
  double gajipokok = bacaangka('Gaji Pokok');
  if (gajipokok <= 0) {
    print('Gaji Pokok harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    double tunjangan = bacaangka('Tunjangan');
    var data = Pegawaitetap(
      id: nomor,
      nama: nama,
      gajipokok: gajipokok,
      tunjangan: tunjangan,
    );
    stdout.write('Beri bonus? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int persen = bacaint('Persentase bonus dari gaji pokok (tanpa %)');
      data.sethasil = data.hitungBonus(persen, gajipokok);
    }
    katalog.add(data);
  } else {
    int lamakontrak = bacaint('Lama Kontrak (bulan)');
    var data = Pegawaikontrak(
      id: nomor,
      nama: nama,
      gajipokok: gajipokok,
      lamakontrak: lamakontrak,
    );
    katalog.add(data);
  }

  nomor++;
  print('Pegawai berhasil ditambahkan');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data pegawai masih kosong');
    return;
  }

  print('\n=== Daftar Pegawai ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Pegawaitetap) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tidak ada bonus';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Gaji Pokok: ${element.getgajipokok} | Tunjangan: ${element.gettunjangan} | Bonus: $hasil',
      );
    } else if (element is Pegawaikontrak) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Gaji Pokok: ${element.getgajipokok} | Kontrak (bln): ${element.getlamakontrak}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data pegawai masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID pegawai yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Pegawai dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Pegawai berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
