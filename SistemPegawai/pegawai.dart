// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Pegawai {
  int? _id;
  String? _nama;
  double? _gajipokok;

  Pegawai({int? id, String? nama, double? gajipokok}) {
    _id = id;
    _nama = nama;
    _gajipokok = gajipokok;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get getgajipokok => _gajipokok;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set setgajipokok(double? gajipokok) => _gajipokok = gajipokok;
}
