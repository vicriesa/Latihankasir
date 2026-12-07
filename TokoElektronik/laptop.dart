import 'barang.dart';
import 'garansi.dart';

class Laptop extends Barang with Garansi {
  int? _ram;

  Laptop({super.id, super.nama, super.harga, int? ram}) {
    _ram = ram;
  }

  int? get getram => _ram;

  set setram(int? ram) => _ram = ram;
}
