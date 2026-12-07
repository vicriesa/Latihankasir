import 'dart:io';
import 'pasien.dart';
import 'pasienrawatinap.dart';
import 'pasienrawatjalan.dart';

// Katalog menyimpan semua objek pasien yang ditambahkan selama program berjalan.
List<Pasien> katalog = [];
// Nomor ID diberikan ke pasien baru dan bertambah setelah data berhasil dibuat.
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
  print('\n--Rumah Sakit Sehat Sentosa--');
  print('====================================');
  print('1. Tambah Pasien');
  print('2. Lihat Pasien');
  print('3. Hapus Pasien');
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
  print('\n--Tambah Pasien--');
  print('1. Pasien Rawat Inap');
  print('2. Pasien Rawat Jalan');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Pasien');
  if (nama.isEmpty) {
    print('Nama Pasien tidak boleh kosong');
    return;
  }
  int usia = bacaint('Usia');
  double biaya = bacaangka('Biaya Perawatan');
  if (biaya <= 0) {
    print('Biaya Perawatan harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    String kamar = bacateks('Nomor Kamar');
    var data = Pasienrawatinap(
      id: nomor,
      nama: nama,
      biaya: biaya,
      usia: usia,
      kamar: kamar,
    );
    stdout.write('Pasien memakai asuransi? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int persen = bacaint('Persentase biaya ditanggung asuransi (tanpa %)');
      data.sethasil = data.hitungBiayaAsuransi(persen, biaya);
    }
    katalog.add(data);
  } else {
    String poli = bacateks('Nama Poli');
    var data = Pasienrawatjalan(
      id: nomor,
      nama: nama,
      biaya: biaya,
      usia: usia,
      poli: poli,
    );
    katalog.add(data);
  }

  nomor++;
  print('Pasien berhasil ditambahkan');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data pasien masih kosong');
    return;
  }

  print('\n=== Daftar Pasien ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Pasienrawatinap) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tanpa asuransi';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Usia: ${element.getusia} | Biaya Perawatan: ${element.getbiaya} | Kamar: ${element.getkamar} | Biaya Dibayar: $hasil',
      );
    } else if (element is Pasienrawatjalan) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Usia: ${element.getusia} | Biaya Perawatan: ${element.getbiaya} | Poli: ${element.getpoli}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data pasien masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID pasien yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Pasien dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Pasien berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
