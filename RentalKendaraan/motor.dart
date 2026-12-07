import 'kendaraan.dart';

class Motor extends Kendaraan {
  int? _cc;

  Motor({super.id, super.nama, super.tarif, int? cc}) {
    _cc = cc;
  }

  int? get getcc => _cc;

  set setcc(int? cc) => _cc = cc;
}
