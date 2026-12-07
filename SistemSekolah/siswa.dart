// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Siswa {
  int? _id;
  String? _nama;
  double? _spp;
  String? _kelas;

  Siswa({int? id, String? nama, double? spp, String? kelas}) {
    _id = id;
    _nama = nama;
    _spp = spp;
    _kelas = kelas;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get getspp => _spp;
  String? get getkelas => _kelas;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set setspp(double? spp) => _spp = spp;
  set setkelas(String? kelas) => _kelas = kelas;
}
