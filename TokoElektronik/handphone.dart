import 'barang.dart';

class Handphone extends Barang {
  int? _memori;

  Handphone({super.id, super.nama, super.harga, int? memori}) {
    _memori = memori;
  }

  int? get getmemori => _memori;

  set setmemori(int? memori) => _memori = memori;
}
