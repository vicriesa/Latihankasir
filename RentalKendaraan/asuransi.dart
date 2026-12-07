// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Total tarif sewa per hari setelah ditambah biaya asuransi.
mixin Asuransi {
  double _hasil = 0;

  double hitungAsuransi(int persen, double tarif) {
    return tarif + (tarif * persen / 100);
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
