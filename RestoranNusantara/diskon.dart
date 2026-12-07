// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Harga setelah dipotong diskon.
mixin Diskon {
  double _hasil = 0;

  double hargaDiskon(int persen, double harga) {
    return harga - (harga * persen / 100);
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
