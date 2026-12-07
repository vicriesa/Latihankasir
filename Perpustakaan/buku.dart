// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Buku {
  int? _id;
  String? _nama;
  double? _dendaperhari;
  String? _penulis;

  Buku({int? id, String? nama, double? dendaperhari, String? penulis}) {
    _id = id;
    _nama = nama;
    _dendaperhari = dendaperhari;
    _penulis = penulis;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get getdendaperhari => _dendaperhari;
  String? get getpenulis => _penulis;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set setdendaperhari(double? dendaperhari) => _dendaperhari = dendaperhari;
  set setpenulis(String? penulis) => _penulis = penulis;
}
