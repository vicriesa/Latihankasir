// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Kendaraan {
  int? _id;
  String? _nama;
  double? _tarif;

  Kendaraan({int? id, String? nama, double? tarif}) {
    _id = id;
    _nama = nama;
    _tarif = tarif;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get gettarif => _tarif;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set settarif(double? tarif) => _tarif = tarif;
}
