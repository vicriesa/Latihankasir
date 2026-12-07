// Kelas abstrak: kerangka umum yang tidak bisa dibuat objeknya langsung.
abstract class Barang {
  int? _id;
  String? _nama;
  double? _harga;

  Barang({int? id, String? nama, double? harga}) {
    _id = id;
    _nama = nama;
    _harga = harga;
  }

  int? get getid => _id;
  String? get getnama => _nama;
  double? get getharga => _harga;

  set setid(int? id) => _id = id;
  set setnama(String? nama) => _nama = nama;
  set setharga(double? harga) => _harga = harga;
}
