import 'pasien.dart';

class Pasienrawatjalan extends Pasien {
  String? _poli;

  Pasienrawatjalan({super.id, super.nama, super.biaya, super.usia, String? poli}) {
    _poli = poli;
  }

  String? get getpoli => _poli;

  set setpoli(String? poli) => _poli = poli;
}
