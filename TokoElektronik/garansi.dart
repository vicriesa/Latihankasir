// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Biaya garansi tambahan = 1% dari harga untuk setiap bulan.
mixin Garansi {
  double _hasil = 0;

  double hitungGaransi(int bulan, double harga) {
    return harga * 0.01 * bulan;
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
