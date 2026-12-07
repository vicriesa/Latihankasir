import 'buku.dart';
import 'denda.dart';

class Bukufisik extends Buku with Denda {
  String? _rak;

  Bukufisik({super.id, super.nama, super.dendaperhari, super.penulis, String? rak}) {
    _rak = rak;
  }

  String? get getrak => _rak;

  set setrak(String? rak) => _rak = rak;
}
