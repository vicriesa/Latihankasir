// Mixin: kemampuan tambahan yang hanya dipakai kelas tertentu (lewat kata kunci with).
// Bonus = persentase tertentu dari gaji pokok.
mixin Bonus {
  double _hasil = 0;

  double hitungBonus(int persen, double gajipokok) {
    return gajipokok * persen / 100;
  }

  double get gethasil => _hasil;

  set sethasil(double hasil) => _hasil = hasil;
}
