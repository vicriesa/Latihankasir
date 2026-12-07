import 'dart:io';
import 'makanan.dart';
import 'menu.dart';
import 'minuman.dart';

// Katalog menyimpan semua objek menu yang ditambahkan selama program berjalan.
List<Menu> katalog = [];
// Nomor ID diberikan ke menu baru dan bertambah setelah data berhasil dibuat.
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
  print('\n--Restoran Nusantara--');
  print('====================================');
  print('1. Tambah Menu');
  print('2. Lihat Menu');
  print('3. Hapus Menu');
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
  print('\n--Tambah Menu--');
  print('1. Makanan');
  print('2. Minuman');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Menu');
  if (nama.isEmpty) {
    print('Nama Menu tidak boleh kosong');
    return;
  }
  double harga = bacaangka('Harga Menu');
  if (harga <= 0) {
    print('Harga Menu harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    int tingkatpedas = bacaint('Tingkat Pedas (0-5)');
    var data = Makanan(
      id: nomor,
      nama: nama,
      harga: harga,
      tingkatpedas: tingkatpedas,
    );
    stdout.write('Beri diskon? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int persen = bacaint('Persentase diskon (tanpa %)');
      data.sethasil = data.hargaDiskon(persen, harga);
    }
    katalog.add(data);
  } else {
    String ukuran = bacateks('Ukuran (Kecil/Sedang/Besar)');
    var data = Minuman(id: nomor, nama: nama, harga: harga, ukuran: ukuran);
    katalog.add(data);
  }

  nomor++;
  print('Menu berhasil ditambahkan');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data menu masih kosong');
    return;
  }

  print('\n=== Daftar Menu ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Makanan) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tidak ada diskon';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Harga Menu: ${element.getharga} | Pedas: ${element.gettingkatpedas} | Harga Diskon: $hasil',
      );
    } else if (element is Minuman) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Harga Menu: ${element.getharga} | Ukuran: ${element.getukuran}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data menu masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID menu yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Menu dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Menu berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
