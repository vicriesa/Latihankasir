import 'buku.dart';

class Bukudigital extends Buku {
  double? _ukuranfile;

  Bukudigital({super.id, super.nama, super.dendaperhari, super.penulis, double? ukuranfile}) {
    _ukuranfile = ukuranfile;
  }

  double? get getukuranfile => _ukuranfile;

  set setukuranfile(double? ukuranfile) => _ukuranfile = ukuranfile;
}
