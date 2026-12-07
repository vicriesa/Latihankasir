// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Total denda keterlambatan = denda per hari x jumlah hari terlambat.
mixin Denda {
  double _hasil = 0;

  double hitungDenda(int harittelat, double dendaperhari) {
    return dendaperhari * harittelat;
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
