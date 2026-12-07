import 'menu.dart';

class Minuman extends Menu {
  String? _ukuran;

  Minuman({super.id, super.nama, super.harga, String? ukuran}) {
    _ukuran = ukuran;
  }

  String? get getukuran => _ukuran;

  set setukuran(String? ukuran) => _ukuran = ukuran;
}
