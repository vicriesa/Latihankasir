// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// SPP bulanan setelah dikurangi potongan.
mixin Potonganspp {
  double _hasil = 0;

  double hitungPotongan(int persen, double spp) {
    return spp - (spp * persen / 100);
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
