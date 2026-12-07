import 'siswa.dart';
import 'potonganspp.dart';

class Siswareguler extends Siswa with Potonganspp {
  String? _jalur;

  Siswareguler({super.id, super.nama, super.spp, super.kelas, String? jalur}) {
    _jalur = jalur;
  }

  String? get getjalur => _jalur;

  set setjalur(String? jalur) => _jalur = jalur;
}
