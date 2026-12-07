import 'pasien.dart';
import 'asuransi.dart';

class Pasienrawatinap extends Pasien with Asuransi {
  String? _kamar;

  Pasienrawatinap({super.id, super.nama, super.biaya, super.usia, String? kamar}) {
    _kamar = kamar;
  }

  String? get getkamar => _kamar;

  set setkamar(String? kamar) => _kamar = kamar;
}
