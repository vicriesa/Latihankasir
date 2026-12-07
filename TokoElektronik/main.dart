import 'dart:io';
import 'barang.dart';
import 'handphone.dart';
import 'laptop.dart';

// Katalog menyimpan semua objek barang yang ditambahkan selama program berjalan.
List<Barang> katalog = [];
// Nomor ID diberikan ke barang baru dan bertambah setelah data berhasil dibuat.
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
  print('\n--Toko Elektronik Sinar Terang--');
  print('====================================');
  print('1. Tambah Barang');
  print('2. Lihat Barang');
  print('3. Hapus Barang');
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
  print('\n--Tambah Barang--');
  print('1. Laptop');
  print('2. Handphone');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Barang');
  if (nama.isEmpty) {
    print('Nama Barang tidak boleh kosong');
    return;
  }
  double harga = bacaangka('Harga Barang');
  if (harga <= 0) {
    print('Harga Barang harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    int ram = bacaint('Kapasitas RAM (GB)');
    var data = Laptop(id: nomor, nama: nama, harga: harga, ram: ram);
    stdout.write('Tambah garansi? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int bulan = bacaint('Lama tambahan garansi (bulan)');
      data.sethasil = data.hitungGaransi(bulan, harga);
    }
    katalog.add(data);
  } else {
    int memori = bacaint('Memori Internal (GB)');
    var data = Handphone(id: nomor, nama: nama, harga: harga, memori: memori);
    katalog.add(data);
  }

  nomor++;
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data barang masih kosong');
    return;
  }

  print('\n=== Daftar Barang ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Laptop) {
      var hasil = element.gethasil > 0
          ? element.gethasil
          : 'Tanpa garansi tambahan';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Harga Barang: ${element.getharga} | RAM GB: ${element.getram} | Biaya Garansi: $hasil',
      );
    } else if (element is Handphone) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Harga Barang: ${element.getharga} | Memori GB: ${element.getmemori}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data barang masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID barang yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Barang dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Barang berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
