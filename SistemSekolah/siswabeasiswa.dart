import 'siswa.dart';

class Siswabeasiswa extends Siswa {
  String? _pemberi;

  Siswabeasiswa({super.id, super.nama, super.spp, super.kelas, String? pemberi}) {
    _pemberi = pemberi;
  }

  String? get getpemberi => _pemberi;

  set setpemberi(String? pemberi) => _pemberi = pemberi;
}
