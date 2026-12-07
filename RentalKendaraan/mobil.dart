import 'kendaraan.dart';
import 'asuransi.dart';

class Mobil extends Kendaraan with Asuransi {
  int? _jumlahkursi;

  Mobil({super.id, super.nama, super.tarif, int? jumlahkursi}) {
    _jumlahkursi = jumlahkursi;
  }

  int? get getjumlahkursi => _jumlahkursi;

  set setjumlahkursi(int? jumlahkursi) => _jumlahkursi = jumlahkursi;
}
