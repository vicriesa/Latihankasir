// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Biaya yang harus dibayar pasien setelah ditanggung asuransi.
mixin Asuransi {
  double _hasil = 0;

  double hitungBiayaAsuransi(int persen, double biaya) {
    return biaya - (biaya * persen / 100);
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
