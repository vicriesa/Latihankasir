// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Pasien {
  int? _id;
  String? _nama;
  double? _biaya;
  int? _usia;

  Pasien({int? id, String? nama, double? biaya, int? usia}) {
    _id = id;
    _nama = nama;
    _biaya = biaya;
    _usia = usia;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get getbiaya => _biaya;
  int? get getusia => _usia;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set setbiaya(double? biaya) => _biaya = biaya;
  set setusia(int? usia) => _usia = usia;
}
