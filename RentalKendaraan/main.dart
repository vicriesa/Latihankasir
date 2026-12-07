import 'dart:io';
import 'kendaraan.dart';
import 'mobil.dart';
import 'motor.dart';

// Katalog menyimpan semua objek kendaraan yang ditambahkan selama program berjalan.
List<Kendaraan> katalog = [];
// Nomor ID diberikan ke kendaraan baru dan bertambah setelah data berhasil dibuat.
int nomor = 1;
// Pemilihan petugas dinonaktifkan.
String petugasAktif = 'Tidak dipilih';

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
      /* case '4':
        pilihpetugas(awal: false);
        break; */
      case '0':
        print('Terima kasih, program selesai');
        return;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print('\n--Rental Kendaraan Maju Jaya--');
  print('Petugas aktif: $petugasAktif');
  print('====================================');
  print('1. Tambah Kendaraan');
  print('2. Lihat Kendaraan');
  print('3. Hapus Kendaraan');
  // print('4. Ganti Petugas');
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

/* Pemilihan petugas dinonaktifkan.
bool pilihpetugas({bool awal = true}) {
  while (true) {
    print('\n--Pilih Petugas--');
    print('1. Petugas 1');
    print('2. Petugas 2');
    print(awal ? '0. Keluar' : '0. Batal');
    stdout.write('Pilih petugas: ');
    String? pilihan = stdin.readLineSync();

    if (pilihan == '1') {
      petugasAktif = 'Petugas 1';
      return true;
    } else if (pilihan == '2') {
      petugasAktif = 'Petugas 2';
      return true;
    } else if (pilihan == '0') {
      return false;
    }
    print('Pilihan tidak valid');
  }
}
*/

// Alur tambah: pilih jenis, isi data, buat objek sesuai jenis, simpan ke katalog.
void tambahdata() {
  print('\n--Tambah Kendaraan--');
  print('1. Mobil');
  print('2. Motor');
  stdout.write('Pilih jenis: ');
  String? jenis = stdin.readLineSync();

  if (jenis != '1' && jenis != '2') {
    print('Jenis tidak valid');
    return;
  }

  String nama = bacateks('Nama Kendaraan');
  if (nama.isEmpty) {
    print('Nama Kendaraan tidak boleh kosong');
    return;
  }
  double tarif = bacaangka('Tarif Sewa per Hari');
  if (tarif <= 0) {
    print('Tarif Sewa per Hari harus berupa angka lebih dari 0');
    return;
  }

  if (jenis == '1') {
    int jumlahkursi = bacaint('Jumlah Kursi');
    var data = Mobil(
      id: nomor,
      nama: nama,
      tarif: tarif,
      jumlahkursi: jumlahkursi,
    );
    stdout.write('Gunakan asuransi? (ya/tidak): ');
    if ((stdin.readLineSync() ?? '').toLowerCase() == 'ya') {
      int persen = bacaint('Persentase asuransi (tanpa %)');
      data.sethasil = data.hitungAsuransi(persen, tarif);
    }
    katalog.add(data);
  } else {
    int cc = bacaint('Kapasitas Mesin (cc)');
    var data = Motor(id: nomor, nama: nama, tarif: tarif, cc: cc);
    katalog.add(data);
  }

  nomor++;
  print('Kendaraan berhasil ditambahkan oleh $petugasAktif');
}

// Alur lihat: tampilkan data dan cek tipe asli objek dengan is.
void lihatdata() {
  if (katalog.isEmpty) {
    print('Data kendaraan masih kosong');
    return;
  }

  print('\n=== Daftar Kendaraan ===');
  int no = 1;
  for (var element in katalog) {
    if (element is Mobil) {
      var hasil = element.gethasil > 0 ? element.gethasil : 'Tanpa Asuransi';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Tarif Sewa per Hari: ${element.gettarif} | Kursi: ${element.getjumlahkursi} | Tarif+Asuransi: $hasil',
      );
    } else if (element is Motor) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | Tarif Sewa per Hari: ${element.gettarif} | CC: ${element.getcc}',
      );
    }
    no++;
  }
}

// Alur hapus: cari berdasarkan ID, minta konfirmasi, lalu hapus dari katalog.
void hapusdata() {
  if (katalog.isEmpty) {
    print('Data kendaraan masih kosong');
    return;
  }

  lihatdata();
  int id = bacaint('Masukkan ID kendaraan yang ingin dihapus');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Kendaraan dengan ID tersebut tidak ada');
    return;
  }

  stdout.write('Yakin hapus ${katalog[index].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Kendaraan berhasil dihapus');
  } else {
    print('Penghapusan dibatalkan');
  }
}
