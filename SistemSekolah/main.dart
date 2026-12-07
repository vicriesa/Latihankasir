import 'dart:io';
import 'siswa.dart';
import 'siswabeasiswa.dart';
import 'siswareguler.dart';

// Katalog menyimpan semua objek siswa yang ditambahkan selama program berjalan.
List<Siswa> katalog = [];
// Nomor ID diberikan ke siswa baru dan bertambah setelah data berhasil dibuat.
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
  print('\n--Sistem Administrasi Sekolah--');
  print('====================================');
  print('1. Tambah Siswa');
  print('2. Lihat Siswa');
  print('3. Hapus Siswa');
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
  print('\n--Tambah Siswa--');
  print('1. Siswa Reguler');
  print('2. Siswa Beasiswa');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Siswa');
  if (nama.isEmpty) {
    print('Nama Siswa tidak boleh kosong');
    return;
  }
  String kelas = bacateks('Kelas');
  double spp = bacaangka('SPP Bulanan');
  if (spp <= 0) {
    print('SPP Bulanan harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    String jalur = bacateks('Jalur Masuk');
    var data = Siswareguler(
      id: nomor,
      nama: nama,
      spp: spp,
      kelas: kelas,
      jalur: jalur,
    );
    stdout.write('Beri potongan SPP? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int persen = bacaint('Persentase potongan SPP (tanpa %)');
      data.sethasil = data.hitungPotongan(persen, spp);
    }
    katalog.add(data);
  } else {
    String pemberi = bacateks('Pemberi Beasiswa');
    var data = Siswabeasiswa(
      id: nomor,
      nama: nama,
      spp: spp,
      kelas: kelas,
      pemberi: pemberi,
    );
    katalog.add(data);
  }

  nomor++;
  print('Siswa berhasil ditambahkan');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data siswa masih kosong');
    return;
  }

  print('\n=== Daftar Siswa ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Siswareguler) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tanpa potongan';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Kelas: ${element.getkelas} | SPP Bulanan: ${element.getspp} | Jalur: ${element.getjalur} | SPP Setelah Potongan: $hasil',
      );
    } else if (element is Siswabeasiswa) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Kelas: ${element.getkelas} | SPP Bulanan: ${element.getspp} | Pemberi: ${element.getpemberi}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data siswa masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID siswa yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Siswa dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Siswa berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
