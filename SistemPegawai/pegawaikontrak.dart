import 'pegawai.dart';

class Pegawaikontrak extends Pegawai {
  int? _lamakontrak;

  Pegawaikontrak({super.id, super.nama, super.gajipokok, int? lamakontrak}) {
    _lamakontrak = lamakontrak;
  }

  int? get getlamakontrak => _lamakontrak;

  set setlamakontrak(int? lamakontrak) => _lamakontrak = lamakontrak;
}
